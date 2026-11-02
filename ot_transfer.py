#!/usr/bin/env python3
"""ot_transfer.py — copy files to the Octatrack's CompactFlash card, safely.

    python3 ot_transfer.py send FILE [FILE ...] --to AUDIO/MYFOLDER
    python3 ot_transfer.py wait [--timeout 180]      just wait for the card to mount
    python3 ot_transfer.py status                    JSON: is a card mounted, and where

THE RULE THIS TOOL ENFORCES
The Octatrack cannot be put into USB DISK MODE remotely. There is no MIDI or SysEx command for
it (see VERIFIED below), so the transfer always begins by asking you to do it on the unit, then
waits for the card to appear. Success is reported only after every file has been read back from
the card and matched by size and SHA-256. Sending MIDI never counts as a transfer.

VERIFIED (OS 1.40C), three independent sources:
  1. Manual 7112ENG-E 8.5.1: "select USB DISK MODE and press [YES]" - a panel action.
  2. Appendix C, the complete MIDI control reference: no disk-mode note, CC or Program Change.
     The unassigned CC numbers (0-6, 9-15, 62-111) are documented as doing nothing.
  3. Firmware: the MAIN MENU table reaches USB DISK MODE through the panel handler, and the MIDI
     dispatch table routes only note/CC/PC/bend/realtime/SysEx. The only SysEx the unit accepts is
     the OS upgrade, over DIN, from the bootloader.
"""
import argparse, hashlib, json, pathlib, re, shutil, subprocess, sys, threading, time, wave

POLL = 1.0
PROBE_TIMEOUT = 2.0        # a stale mount blocks forever; never wait longer than this

def _candidate_volumes():
    """Removable volumes from the mount table. Reading /Volumes itself is safe; entering a
    stale mount is not, so the probe below is always time-boxed."""
    try:
        out = subprocess.run(["mount"], capture_output=True, text=True, timeout=5).stdout
    except Exception:
        return []
    vols = []
    for line in out.splitlines():
        m = re.match(r"\S+ on (/Volumes/[^(]+) \(([^,)]+)", line)
        if m:
            vols.append((pathlib.Path(m.group(1).rstrip()), m.group(2)))
    return vols

def _probe(v, result):
    try:
        result["hit"] = bool(any(v.glob("SET_*")) or any(v.glob("OCTATRACK*.bin")))
        result["ok"] = True
    except Exception as e:
        result["ok"] = False; result["err"] = str(e)

def probe_volume(v):
    """-> 'octatrack' | 'other' | 'stale'. Never blocks for more than PROBE_TIMEOUT."""
    result = {}
    t = threading.Thread(target=_probe, args=(v, result), daemon=True)
    t.start(); t.join(PROBE_TIMEOUT)
    if t.is_alive():
        return "stale"
    if not result.get("ok"):
        return "stale"
    return "octatrack" if result.get("hit") else "other"

def scan_volumes():
    """-> (card_or_None, [stale paths])"""
    card, stale = None, []
    for v, fstype in _candidate_volumes():
        kind = probe_volume(v)
        if kind == "stale":
            stale.append(v)
        elif kind == "octatrack" and card is None:
            card = v
    return card, stale

def find_card():
    return scan_volumes()[0]

def sha(p, chunk=1 << 20):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for b in iter(lambda: f.read(chunk), b""):
            h.update(b)
    return h.hexdigest()

def warn_stale(stale, quiet=False):
    if stale and not quiet:
        for v in stale:
            print(f"  !! {v} is mounted but does not respond: a stale mount left behind when the unit\n"
                  f"     exited USB DISK MODE. Any read or write to it blocks forever, so it is skipped.\n"
                  f"     The card must be remounted before a transfer can work.")

def wait_for_card(timeout=180, quiet=False):
    card, stale = scan_volumes()
    warn_stale(stale, quiet)
    if card:
        if not quiet: print(f"card already mounted: {card}")
        return card
    if not quiet:
        print("\n  ON THE OCTATRACK, DO THIS NOW:")
        print("    PROJECT  >  SYSTEM  >  USB DISK MODE   then press [YES]")
        print("\n  (There is no MIDI or SysEx command that can do this remotely; see --help.)")
        print("  Stop playback first: DISK MODE halts the sequencer and the USB audio stream.\n")
    t0 = time.time()
    while time.time() - t0 < timeout:
        card, stale = scan_volumes()
        if card:
            if not quiet: print(f"\ncard mounted: {card}")
            return card
        if not quiet:
            left = int(timeout - (time.time() - t0))
            print(f"\r  waiting for the card to mount… {left:3d}s left", end="", flush=True)
        time.sleep(POLL)
    if not quiet: print("\n  timed out: no Octatrack card appeared.")
    return None

def wav_note(p):
    if p.suffix.lower() != ".wav":
        return ""
    try:
        with wave.open(str(p)) as w:
            rate, depth, ch = w.getframerate(), w.getsampwidth() * 8, w.getnchannels()
        bits = []
        if rate != 44100: bits.append(f"{rate} Hz, the Octatrack expects 44100")
        if depth not in (16, 24): bits.append(f"{depth}-bit")
        return ("  [" + "; ".join(bits) + "]") if bits else ""
    except Exception:
        return ""

def cmd_send(files, to, timeout):
    srcs = []
    for f in files:
        p = pathlib.Path(f).expanduser()
        if p.is_dir(): srcs.extend(sorted(x for x in p.rglob("*") if x.is_file()))
        elif p.exists(): srcs.append(p)
        else: print(f"  !! not found: {p}")
    if not srcs:
        print("nothing to send"); return 2
    total = sum(p.stat().st_size for p in srcs)
    print(f"to send: {len(srcs)} file(s), {total/1048576:.1f} MB  ->  <card>/{to}")
    for p in srcs[:12]: print(f"  {p.name}{wav_note(p)}")
    if len(srcs) > 12: print(f"  … {len(srcs)-12} more")

    card = wait_for_card(timeout)
    if not card:
        print("\nTRANSFER NOT PERFORMED. The card never mounted, so nothing was copied.")
        return 1
    dest = card / to
    try:
        dest.mkdir(parents=True, exist_ok=True)
    except Exception as e:
        print(f"cannot create {dest}: {e}"); return 1

    print(f"\ncopying into {dest}")
    ok, failed = [], []
    for p in srcs:
        d = dest / p.name
        try:
            shutil.copyfile(p, d)                      # copyfile only: no ._ sidecars on the card
            want_size, want_hash = p.stat().st_size, sha(p)
            got_size = d.stat().st_size
            got_hash = sha(d)                          # read back FROM THE CARD
            if got_size == want_size and got_hash == want_hash:
                ok.append(p.name); print(f"  verified  {p.name}  ({got_size/1024:.0f} KB)")
            else:
                failed.append((p.name, "content differs after read-back")); print(f"  FAILED    {p.name}: read-back mismatch")
        except Exception as e:
            failed.append((p.name, str(e))); print(f"  FAILED    {p.name}: {e}")

    print("\n" + "-" * 60)
    if failed and ok:
        print(f"PARTIAL: {len(ok)} verified on the card, {len(failed)} failed.")
    elif failed:
        print(f"TRANSFER FAILED: 0 of {len(srcs)} files verified.")
    else:
        print(f"TRANSFER COMPLETE: all {len(ok)} file(s) are on the card and verified by SHA-256.")
    for n, why in failed: print(f"  {n}: {why}")
    print(f"card: {dest}")
    return 0 if not failed else 1

def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    sub = ap.add_subparsers(dest="cmd")
    s = sub.add_parser("send"); s.add_argument("files", nargs="+")
    s.add_argument("--to", default="AUDIO"); s.add_argument("--timeout", type=float, default=180)
    w = sub.add_parser("wait"); w.add_argument("--timeout", type=float, default=180)
    sub.add_parser("status")
    a = ap.parse_args()
    if a.cmd == "send": return cmd_send(a.files, a.to.strip("/"), a.timeout)
    if a.cmd == "wait": return 0 if wait_for_card(a.timeout) else 1
    if a.cmd == "status":
        c, stale = scan_volumes()
        print(json.dumps(dict(mounted=bool(c), card=str(c) if c else None,
                              stale_mounts=[str(x) for x in stale],
                              remote_disk_mode_supported=False,
                              reason="no documented MIDI or SysEx command enters USB DISK MODE (manual 8.5.1, Appendix C, firmware menu/MIDI tables)")))
        return 0
    ap.print_help(); return 0

if __name__ == "__main__":
    sys.exit(main())
