# psu-wall-mount

## Purpose
Mount the Ender 3 Pro's MeanWell LRS-350-24 power supply permanently on the wall, so the
printer can be unplugged and moved away for maintenance/upgrades without unbolting the PSU.

## Concept
- **Bracket** (`part="bracket"`): a 196 × 75 × 7 mm plate screwed to the PSU's **side mounting
  holes** — the same two holes that hold it to the printer — so the PSU sits on the wall the
  same way it sat on the frame: vertical, terminals/switch box down, standing ~115 mm off the wall.
  Rails either side locate the PSU. The plate hangs on 4 drywall-anchored screws via keyholes.
- **XT60 dock** (`part="xt60_dock"`): separate small part screwed to the wall below the PSU,
  wherever the cable reaches. Holds the PSU-side **female** XT60 pointing down; a zip tie through
  the base clamps its wires. The printer's lead ends in the male XT60 and pushes up into it.
- Mains side (switch/IEC box, AC terminals) stays stock and untouched.

## Requirements
| Dimension / feature | Value | Notes |
|---------------------|-------|-------|
| PSU side face       | 30 mm (`psu_thick`) | Datasheet 30, measured 29.5; rails give 1 mm total clearance |
| PSU hole spacing    | 152 mm (`psu_hole_dist`) | Measured "about 6 in"; holes slotted ±6 mm (`psu_hole_slop`) |
| PSU screws          | M3 or M4 (slot 4.4 mm, counterbore Ø8.5 × 4) | Heads sit recessed on the wall side |
| Overall PSU         | 248 × 114 × 29.5 mm | Body 215 + switch/IEC box at the bottom |
| Wall fasteners      | 4 × #8 / 4 mm screws in drywall anchors | Keyholes: Ø10 entry, Ø4.6 slot, head recess Ø9 × 3.5 |
| XT60 pocket         | 16.0 × 8.2 mm + 0.2 clearance per side | Amass XT60 female; verify against your connector |
| Ventilation         | PSU side faces & ends left open | LRS-350 has a fan; nothing in the airflow path |
| Load                | ~1 kg PSU + cable pull | Same screw loading as on the printer frame |

## Install
1. Measure the actual hole spacing on the PSU; if it's not within 146–158 mm, change
   `psu_hole_dist` and re-render.
2. **PSU screw length:** the screws now pass through 3 mm of plastic instead of the printer
   frame. Use screws that reach **no deeper into the PSU than the originals did** — longer
   screws can touch the PSU's internals. Typically original length − frame thickness + 3 mm.
3. Mark keyhole positions from the printed bracket (locked position = top of each slot), fit
   drywall anchors, and leave the screw heads ~3 mm proud of the wall.
4. Bolt the bracket to the PSU, hang it on the screws (enter the round holes, slide down).
5. Fit an XT60 inline in the 24 V lead: **female on the PSU side** (live side gets the shrouded
   contacts), male on the printer side. Use ≥ 14 AWG, matching the stock lead. Mount the dock.

## Print
- Material: PETG (`FILAMENT=petg`)
- Orientation: as modelled, wall face down — keyhole and counterbore recesses are on the bed
  face, and layers run parallel to the wall so the screw loads don't split layers.
- Supports: none (recess ceilings are short bridges)
- Slice: `make slice NAME=psu-wall-mount FILAMENT=petg SLICE_ARGS="--perimeters 4 --fill-density 40%"`
- Estimate (Ender 3 Pro profile, 1000 mm/s² accel): 93 g, ~9 h 6 m for both parts

## Revisions
| Date | Change | Why / result |
|------|--------|--------------|
| 2026-12-12 | Created | Draft spec |
| 2026-12-12 | Answers: XT60 plug, drywall, vertical terminals-down, measured 248 × 114 × 29.5 | |
| 2026-12-12 | v1 model: side-hole bracket with keyholes + separate XT60 dock | Uses known holes; dock placement independent of switch-box geometry |
| 2026-12-13 | **Superseded** by shelf-psu-mount (see printer-shelf) | Printer shelf plan; kept for reference |
