#!/usr/bin/env python3
"""ot_import.py — import an Octatrack project SNAPSHOT from the CF card to the Mac, so the
OT Bridge device never needs the card again. Read-only on the card; writes only under
~/Music/Music Production/Hardware/Octatrack/Software/Octatrack Bridge/snapshots/.

  python3 ot_import.py list                     what projects are on the mounted card
  python3 ot_import.py snap [PROJECT ...]       copy + hash + build preview JSON (default: all)
  python3 ot_import.py status                   local snapshots, ages, staleness
  python3 ot_import.py verify PROJECT           re-hash the card against the newest snapshot (DISK MODE)
  python3 ot_import.py current PROJECT          point the device at this project's newest snapshot

USB DISK MODE is required for list/snap/verify and stops normal performance. status works any time.
A snapshot is the unit's AUTOSAVED state at capture time, not its live unsaved state."""
import hashlib, json, pathlib, shutil, subprocess, sys, time

CARD_SET_GLOB = "SET_*"
STORE = pathlib.Path.home() / "Music/Music Production/Hardware/Octatrack/Software/Octatrack Bridge/snapshots"
HERE = pathlib.Path(__file__).resolve().parent
WANT = ("project.work", "markers.work")

def cards():
    out = []
    for v in pathlib.Path("/Volumes").iterdir():
        try:
            if any(v.glob(CARD_SET_GLOB)) or (v / "OCTATRACK_OCTABAM1.bin").exists():
                out.append(v)
        except (PermissionError, OSError):
            pass
    return out

def projects_on(card):
    out = []
    for s in sorted(card.glob(CARD_SET_GLOB)):
        for p in sorted(s.iterdir()):
            if p.is_dir() and not p.name.startswith("._") and (p / "project.work").exists():
                out.append(p)
    return out

def sha(p):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for chunk in iter(lambda: f.read(1 << 20), b""):
            h.update(chunk)
    return h.hexdigest()

def cmd_list():
    cs = cards()
    if not cs:
        print("No Octatrack card mounted. Put the unit in USB DISK MODE (PROJECT > SYSTEM > USB DISK MODE).")
        return 1
    for c in cs:
        print(f"card {c}")
        for p in projects_on(c):
            banks = sorted(p.glob("bank*.work"))
            newest = max((b.stat().st_mtime for b in banks), default=0)
            print(f"  {p.parent.name}/{p.name:20} {len(banks):2d} banks, newest bank saved "
                  f"{time.strftime('%Y-%m-%d %H:%M', time.localtime(newest))}")
    return 0

def cmd_snap(names):
    cs = cards()
    if not cs:
        print("No Octatrack card mounted. Enter USB DISK MODE first; nothing was copied.")
        return 1
    STORE.mkdir(parents=True, exist_ok=True)
    stamp = time.strftime("%Y-%m-%d_%H%M")
    done = []
    for c in cs:
        for p in projects_on(c):
            if names and p.name not in names:
                continue
            dest = STORE / f"{p.name} {stamp}"
            dest.mkdir(parents=True, exist_ok=True)
            files, total = {}, 0
            for src in sorted(p.glob("bank*.work")) + [p / w for w in WANT if (p / w).exists()]:
                shutil.copyfile(src, dest / src.name)          # no metadata, no ._ clutter
                d = dest / src.name
                if d.stat().st_size != src.stat().st_size:
                    print(f"  !! size mismatch on {src.name}; snapshot aborted")
                    return 2
                files[src.name] = dict(sha256=sha(d), size=d.stat().st_size,
                                       card_mtime=time.strftime("%Y-%m-%d %H:%M", time.localtime(src.stat().st_mtime)))
                total += d.stat().st_size
            man = dict(project=p.name, set=p.parent.name, card=str(c), captured=time.strftime("%Y-%m-%d %H:%M:%S"),
                       captured_epoch=int(time.time()), files=files, bytes=total,
                       note="AUTOSAVED card state at capture time; NOT the unit's live unsaved state. "
                            "Edits made on the Octatrack after this moment are not in here.")
            (dest / "snapshot.json").write_text(json.dumps(man, indent=1))
            # build the preview JSON from the LOCAL copy, never from the card
            out = dest / f"{p.name}.otbridge.json"
            r = subprocess.run([sys.executable, str(HERE / "ot_scenes.py"), str(dest), str(out)],
                               capture_output=True, text=True)
            print(r.stdout.strip().splitlines()[0] if r.stdout.strip() else r.stderr.strip()[:200])
            if out.exists():
                doc = json.loads(out.read_text()); doc["snapshot"] = man
                out.write_text(json.dumps(doc))
                shutil.copyfile(out, STORE / "current.otbridge.json")
                (STORE / "current.txt").write_text(str(out) + "\n")
            print(f"  snapshot: {dest}  ({total//1024} KB, {len(files)} files)")
            done.append(dest)
    if not done:
        print("nothing matched; try: python3 ot_import.py list")
        return 1
    print(f"\ncurrent snapshot for the device -> {STORE/'current.otbridge.json'}")
    return 0

def cmd_status():
    if not STORE.exists():
        print(f"no snapshots yet at {STORE}"); return 1
    rows = []
    for d in sorted(STORE.iterdir()):
        m = d / "snapshot.json"
        if d.is_dir() and m.exists():
            man = json.loads(m.read_text())
            age = (time.time() - man["captured_epoch"]) / 3600
            rows.append((man["captured_epoch"], man["project"], man["captured"], age, len(man["files"]), d.name))
    if not rows:
        print(f"no snapshots yet at {STORE}"); return 1
    rows.sort(reverse=True)
    print(f"{'project':22} {'captured':20} {'age':>10}  files")
    for _, proj, cap, age, n, _d in rows:
        flag = "" if age < 24 else ("  STALE?" if age < 24 * 7 else "  STALE")
        print(f"{proj:22} {cap:20} {age:7.1f} h  {n:2d}{flag}")
    cur = STORE / "current.txt"
    if cur.exists():
        print(f"\ndevice reads: {(STORE/'current.otbridge.json')}\n  built from: {cur.read_text().strip()}")
    print("\nA snapshot is the card's autosaved state. If you changed scenes, parts or machines on the unit\n"
          "since the capture, re-snapshot: stop playback, enter USB DISK MODE, run `snap`, eject, leave DISK MODE.")
    return 0

def cmd_verify(name):
    cs = cards()
    if not cs:
        print("No card mounted; verify needs USB DISK MODE."); return 1
    snaps = [d for d in STORE.iterdir() if d.is_dir() and d.name.startswith(name + " ")] if STORE.exists() else []
    if not snaps:
        print(f"no local snapshot for {name}"); return 1
    d = sorted(snaps)[-1]
    man = json.loads((d / "snapshot.json").read_text())
    for c in cs:
        for p in projects_on(c):
            if p.name != name:
                continue
            diff = [f for f, rec in man["files"].items() if (p / f).exists() and sha(p / f) != rec["sha256"]]
            print(f"{name}: snapshot {man['captured']} vs card now -> "
                  + (f"{len(diff)} file(s) CHANGED: {', '.join(sorted(diff))}" if diff else "identical, snapshot is current"))
            return 0
    print(f"{name} not on the card"); return 1

def cmd_current(name):
    snaps = [d for d in STORE.iterdir() if d.is_dir() and d.name.startswith(name + " ")] if STORE.exists() else []
    if not snaps:
        print(f"no local snapshot for {name}; run `snap` in USB DISK MODE"); return 1
    d = sorted(snaps)[-1]
    js = list(d.glob("*.otbridge.json"))
    if not js:
        print(f"{d} has no preview JSON"); return 1
    shutil.copyfile(js[0], STORE / "current.otbridge.json")
    (STORE / "current.txt").write_text(str(js[0]) + "\n")
    man = json.loads((d / "snapshot.json").read_text())
    print(f"device now previews {name}, snapshot of {man['captured']}")
    return 0

if __name__ == "__main__":
    a = sys.argv[1:]
    c = a[0] if a else "status"
    sys.exit(cmd_list() if c == "list" else cmd_snap(a[1:]) if c == "snap" else
             cmd_status() if c == "status" else cmd_verify(a[1]) if c == "verify" and len(a) > 1 else
             cmd_current(a[1]) if c == "current" and len(a) > 1 else (print(__doc__) or 0))
