# OT Bridge v0.3 — layout mockup for review

Device 1000 × 168 (Live's device height is fixed; width is free). Visual language from the MKII:
charcoal panels, recessed sub-panels, small white labels, restrained orange for section headers
and active states only.

```
┌─ MIDI I/O ──────────────────────────────┬─ PERFORMANCE ──────────────────┬─ DISPLAY ───────────────────────────────────────────────┐
│                                         │                                │ [PREVIEW|MONITOR]  Bank[A] Ptn[1] [Follow PC] [IMPORT…] │
│  INPUT                                  │  TRACK                         │ ┌─────────────────────────────────────────────────────┐ │
│  ┌───────────────────────────────────┐  │  [ALL][T1][T2][T3][T4]…[T8]    │ │ Track Parameter  Part  A    B   Preview@xf  Basis   │ │
│  │ Elektron Octatrack DPS-1      ▾   │  │                                │ │ T2    FX1 BASE   0     70   62  66.0        linear  │ │
│  └───────────────────────────────────┘  │   A [ 1 ▾]        B [ 4 ▾]     │ │ T2    FX1 WDTH   127   0    14  7.1         linear  │ │
│  ● CONNECTED            ch 10           │                                │ │ T6    FX2 TIME   90    58   —   74.1        linear  │ │
│                                         │  ╞════════════╪═══════════════╡│ │ …                                                   │ │
│  OUTPUT                                 │   XFADE                 64     │ │                                                     │ │
│  ┌───────────────────────────────────┐  │                                │ │                                                     │ │
│  │ Elektron Octatrack DPS-1      ▾   │  │  ┌──────────────────────────┐  │ └─────────────────────────────────────────────────────┘ │
│  └───────────────────────────────────┘  │  │    SEND TO OCTATRACK     │  │ HW   xf 64  A 1  B 4  PC A01            @21:03:41      │
│  ● ARMED                                │  └──────────────────────────┘  │ LOCAL xf 64(hw) A 1(snap) B 4(snap) ch10 out 3 in 128   │
│ ┌─ ACTIVITY ───────────────────────────┐│  SNAPSHOT EZBT_2FF_116         │                                                         │
│ │ IN ●   OUT ○   CC 48 = 64   ch 10    ││  captured 16:35  (4.5 h old)   │                                                         │
│ │ → Analog Rytm (hardware)  [configured]││                                │                                                         │
│ └──────────────────────────────────────┘│                                │                                                         │
└─────────────────────────────────────────┴────────────────────────────────┴─────────────────────────────────────────────────────────┘
```

## Zones

**1. MIDI I/O (x 6–300).** INPUT and OUTPUT are separate recessed sub-panels, each with one wide
port selector reading the track's actual MIDI From / MIDI To through the Live API, plus a status
line (`● CONNECTED` green, `● NOT FOUND` red) and the channel field. The **ACTIVITY** strip below is
its own recessed panel containing **no interactive objects at all**, so monitoring can never change
routing: two independent indicators (IN, OUT), the latest message decoded as type, channel, number
and value, and the destination line, which reads `Unknown destination` whenever the routing model
cannot decide.

**2. PERFORMANCE (x 306–560).** Follows the hardware: track selection on top, then scene **A** on the
left of the crossfader and scene **B** on its right, exactly as the A and B buttons flank the fader on
the unit. Track selection is functional, not decorative: it filters the preview to one track. Below,
the explicit send action, then the snapshot name and age.

**3. DISPLAY (x 566–994).** The "screen". A tab switches the grid between **PREVIEW** (scene morph
preview) and **MONITOR** (live MIDI log with a destination and basis column). Bank, pattern, Follow PC
and the snapshot import sit in its header row because they decide what the screen shows. The two
status lines sit under the grid where they have room to be read.

## Fixes to the v0.2 problems visible in the screenshot

| Problem | Fix |
|---|---|
| "A" and "B" labels overlap their menus | labels placed left of each menu with explicit gutters |
| status rendered as message boxes, quotes visible | plain comments, 7 pt, no box |
| grid is a bright white block with scrollbars | cellblock given the dark theme, sized to its panel |
| everything crammed in the left third | three balanced zones across 1000 px |
| title ran into the crossfader | section headers on their own row per zone |
| no sense of in/out traffic | dedicated IN and OUT indicators plus a latest-message readout |

## Colours (from the hardware photo)

| Use | RGBA |
|---|---|
| panel | 0.16 0.17 0.18 |
| recessed sub-panel | 0.11 0.12 0.13 |
| section header (orange) | 0.95 0.42 0.15 |
| label | 0.88 0.89 0.90 |
| dim label | 0.55 0.57 0.58 |
| active indicator | 0.35 0.85 0.45 |
| warning | 0.90 0.25 0.20 |

Functionality preserved: crossfader CC 48, scenes CC 55/56, channel, explicit send, no transmission
on load or preset restore, echo-free hardware feedback, snapshot preview with provenance, Follow PC.
