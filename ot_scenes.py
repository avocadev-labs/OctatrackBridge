#!/usr/bin/env python3
"""ot_scenes.py — read an Octatrack project folder (bankNN.work files, OS 1.40C
layout) and write <out>.json with, per bank and part: machine per track, FX1/FX2
ids, page-1 knob values, the 16 scenes' locks and the assigned scene A/B, plus
the pattern -> part map. Read-only. Offsets: octabam docs/firmware/PARTS.md,
PARAM_PAGES.md 5a, MIDI.md appendix C, tools/hw/ot_project.py.

    python3 ot_scenes.py "<project dir>" [out.json]
"""
import json, pathlib, sys, time, re

PART_BASE, PART_STRIDE, FILE_SKEW = 0x8eed6, 0x18bb, 9     # file record = RAM Part + 9 bytes
RAM = dict(fx1=0x000, fx2=0x008, sceneA=0x010, sceneB=0x011, levels=0x012, machines=0x022,
           pb_p1=0x02a, lam_p1=0x11a, scenes=0x662)       # offsets inside the RAM Part
MACHINES = {0: "STATIC", 1: "FLEX", 2: "THRU", 3: "NEIGHBOR", 4: "PICKUP"}
FX = {0x00: "NONE", 0x04: "FILTER", 0x05: "SPATIALIZER", 0x08: "DELAY", 0x0c: "EQ", 0x0d: "DJ EQ",
      0x10: "PHASER", 0x11: "FLANGER", 0x12: "CHORUS", 0x13: "COMB FILTER", 0x14: "PLATE REV",
      0x15: "SPRING REV", 0x16: "DARK REV", 0x18: "COMPRESSOR", 0x19: "MULTIBCOMP", 0x1c: "LO-FI"}
PB_NAMES = {"STATIC": ["PTCH", "STRT", "LEN", "RATE", "RTRG", "RTIM"], "FLEX": ["PTCH", "STRT", "LEN", "RATE", "RTRG", "RTIM"],
            "THRU": ["INAB", "VOL", "-", "INCD", "VOL", "-"], "NEIGHBOR": ["-"] * 6, "PICKUP": ["PTCH", "DIR", "LEN", "RATE", "GAIN", "OP"]}
FX_NAMES = {"NONE": ["-"] * 6, "FILTER": ["BASE", "WDTH", "Q", "DEP", "ATK", "DEC"], "EQ": ["FRQ1", "GN1", "Q1", "FRQ2", "GN2", "Q2"],
            "DJ EQ": ["LS F", "HS F", "LOWG", "MIDG", "HI G", "-"], "PHASER": ["CNTR", "DEP", "SPD", "FB", "WID", "MIX"],
            "FLANGER": ["DEL", "DEP", "SPD", "FB", "WID", "MIX"], "CHORUS": ["DEL", "DEP", "SPD", "FB", "WID", "MIX"],
            "SPATIALIZER": ["INP", "DPTH", "WDTH", "HP", "LP", "SEND"], "COMB FILTER": ["PTCH", "TUNE", "LP", "FB", "MIX", "-"],
            "COMPRESSOR": ["ATK", "REL", "THRS", "RAT", "GAIN", "MIX"], "LO-FI": ["DIST", "AMF", "SRR", "BRR", "AMD", "-"],
            "DELAY": ["TIME", "FB", "VOL", "BASE", "WDTH", "SEND"], "PLATE REV": ["TIME", "DAMP", "GATE", "HP", "LP", "MIX"],
            "SPRING REV": ["TIME", "HP", "LP", "MIX", "-", "-"], "DARK REV": ["TIME", "SHVG", "SHVF", "HP", "LP", "MIX"],
            "MULTIBCOMP": ["?", "?", "?", "?", "?", "?"]}
LFO_NAMES = ["SPD1", "SPD2", "SPD3", "DEP1", "DEP2", "DEP3"]
AMP_NAMES = ["ATK", "HOLD", "REL", "VOL", "BAL", "XVOL"]
PAGES = ["PB", "LFO", "AMP", "FX1", "FX2"]

def part_record(data, p):
    base = PART_BASE + p * PART_STRIDE + FILE_SKEW
    return data[base:base + 0x18b2]

def parse_part(rec):
    mach = [rec[RAM["machines"] + t] for t in range(8)]
    fx1 = [rec[RAM["fx1"] + t] for t in range(8)]
    fx2 = [rec[RAM["fx2"] + t] for t in range(8)]
    tracks = []
    for t in range(8):
        m = MACHINES.get(mach[t], f"?{mach[t]}")
        f1, f2 = FX.get(fx1[t], f"?{fx1[t]:#x}"), FX.get(fx2[t], f"?{fx2[t]:#x}")
        pb = list(rec[RAM["pb_p1"] + t * 30 + mach[t] * 6:][:6]) if mach[t] < 5 else [None] * 6
        lam = rec[RAM["lam_p1"] + t * 24:][:24]
        p1 = pb + list(lam)                       # flat 0..29: PB LFO AMP FX1 FX2
        names = PB_NAMES.get(m, ["?"] * 6) + LFO_NAMES + AMP_NAMES + FX_NAMES.get(f1, ["?"] * 6) + FX_NAMES.get(f2, ["?"] * 6)
        tracks.append(dict(track=t + 1, machine=m, fx1=f1, fx2=f2, level=rec[RAM["levels"] + 2 * t],
                           cue=rec[RAM["levels"] + 2 * t + 1], p1=p1, names=names))
    scenes = []
    for s in range(16):
        st = []
        for t in range(8):
            raw = rec[RAM["scenes"] + s * 0x100 + t * 0x20:][:32]
            st.append([None if b >= 0x80 else b for b in raw[:30]] + [raw[30], raw[31]])
        scenes.append(st)
    return dict(sceneA=rec[RAM["sceneA"]] + 1, sceneB=rec[RAM["sceneB"]] + 1, tracks=tracks, scenes=scenes)

def parse_bank(path):
    data = path.read_bytes()
    ptrns = [m.start() for m in re.finditer(rb"PTRN", data)] + [PART_BASE]
    pat_part = [data[ptrns[i + 1] - 5] + 1 for i in range(16)]
    parts = [parse_part(part_record(data, p)) for p in range(4)]
    saved = [parse_part(part_record(data, p)) for p in range(4, 8)]
    for p, s in zip(parts, saved):
        p["differs_from_saved"] = (p["tracks"], p["scenes"], p["sceneA"], p["sceneB"]) != (s["tracks"], s["scenes"], s["sceneA"], s["sceneB"])
    return dict(pattern_part=pat_part, parts=parts, mtime=time.strftime("%Y-%m-%d %H:%M", time.localtime(path.stat().st_mtime)),
                size=len(data))

def main():
    pdir = pathlib.Path(sys.argv[1])
    out = pathlib.Path(sys.argv[2]) if len(sys.argv) > 2 else pathlib.Path(__file__).with_name(pdir.name.replace(" ", "_") + ".otbridge.json")
    banks = {}
    for i in range(1, 17):
        f = pdir / f"bank{i:02d}.work"
        if f.exists():
            banks[chr(64 + i)] = parse_bank(f)
    doc = dict(project=pdir.name, source=str(pdir), generated=time.strftime("%Y-%m-%d %H:%M"),
               note="values are the OT's autosaved .work files at snapshot time; 0..127 raw knob bytes; scene lock None = unlocked",
               pages=PAGES, banks=banks)
    out.write_text(json.dumps(doc))
    # summary
    print(f"{pdir.name}: {len(banks)} banks -> {out} ({out.stat().st_size//1024} KB)")
    for b, bank in banks.items():
        locks = sum(1 for p in bank["parts"] for s in p["scenes"] for t in s for v in t[:30] if v is not None)
        if locks:
            print(f"  bank {b} ({bank['mtime']}): pattern->part {bank['pattern_part']}; {locks} scene locks; "
                  + "; ".join(f"part{i+1} A{p['sceneA']}/B{p['sceneB']} " + ",".join(t['machine'][:2] for t in p['tracks']) for i, p in enumerate(bank['parts'])))
    return doc

if __name__ == "__main__":
    main()
