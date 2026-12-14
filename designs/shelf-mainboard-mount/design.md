# shelf-mainboard-mount

## Purpose
Hold the Creality 4.2.7 mainboard under the printer shelf (see `printer-shelf`), next to the
PSU and Pi. Replaces `electronics-box`.

## Concept
- **Mount** (`part="mount"`): plate screwed to the shelf through 4 slotted wood-screw tabs; the
  board hangs below on 5 standoffs, component side toward the floor so every connector can be
  plugged from below. Vent window in the plate; a rib ties the mid-board standoff (D) in.
- **Template** (`part="template"`): 0.6 mm outline with a 2.8 mm pin at each hole. Print it
  first and drop the spare 4.2.2 onto it: if all five pins go through, the hole positions are
  right.
- **Driver fan duct** (`part="fan_duct"`): the stock 40 mm (4010) case fan blows up through a
  duct that spreads its air over a 75 × 14 mm slot under all four stepper-driver heatsinks.
  The duct hangs from holes A and B on two printed 9 mm spacers, using the board's own screws
  (M3 × 18 at A and B). The fan sits shifted toward the board centre so it stays clear of the
  motor plugs. Wire it to always-on 24 V (the 4.2.7 has no spare switchable fan output).
  Driver positions are estimated from the photo; check the slot lines up before printing.

## Requirements
| Dimension / feature | Value | Notes |
|---------------------|-------|-------|
| Board               | 102 × 70.47 mm | Length from Creality spec, width measured |
| Holes (centre, from left / bottom edge) | A 20.00, 67.0 · B 82.46, 67.0 · C 2.46, 31.5 · D 34.38, 29.0 · E 97.50, 2.5 | Calipers on the spare 4.2.2 (same layout as 4.2.7); viewed component side up, stepper connectors at the top |
| Board screws        | M3 × 8 at C, D, E; M3 × 18 at A, B (arm 3 + spacer 9 + PCB 1.6 + ~4.4 into the standoff) | Self-tapping into 2.6 mm pilots; `m3_pilot = 4.0` for heat-set inserts |
| Fan                 | Stock 4010 24 V, 4 × M3 × 16 + nuts | Always-on 24 V |
| Standoff height     | 6 mm | Clears underside solder joints |
| Wood screws         | 4 × #8 / 4 mm pan-head, ~1/2 in | Slots allow ±3 mm |
| Depth below shelf   | ~44 mm with the fan (plate 3 + standoff 6 + PCB 1.6 + spacer 9 + duct 14 + fan 10) | PSU straps are 35.5 mm |
| Clearance under duct | 9 mm | Verified by dry fit with the printed spacers |

## Print
- Material: PETG; plate down, standoffs up; no supports
- Template: `make render NAME=shelf-mainboard-mount DEFS="-D 'part=\"template\"'"`
  (sliced copy: `out/template.gcode`): 1.2 g, ~9 min
- Mount: 15 g, ~1 h 49 m
- Fan duct + 2 spacers (`out/fan_duct.gcode`): 7 g, ~41 min. Some duct walls lean ~55°;
  PETG copes (slight sag inside the duct only). duct_h = 20 makes it 45°-safe at +6 mm depth.

## Open questions
1. Heatsink height and driver positions (photo estimate: x 7–76, y 47–57).

## Revisions
| Date | Change | Why / result |
|------|--------|--------------|
| 2026-12-13 | Created from caliper measurements | Hole pattern A–E |
| 2026-12-13 | Rib to standoff D; template cut to an outline | Mesh check found D floating; template 52 → 9 min |
| 2026-12-13 | Fan duct for the stock 40 mm fan | User choice; spreads air over all 4 drivers, fan kept clear of motor plugs |
| 2026-12-13 | Template printed: spare 4.2.2 drops onto all 5 pins | Hole positions confirmed; mount ready to print |
| 2026-12-14 | Mount plate printed; spare board lines up with all standoffs | Ready to install |
| 2026-12-14 | Fan duct + spacers printed | Dry fit against the drivers not yet reported |
| 2026-12-14 | Dry fit with the 9 mm spacers: fits well | First dry fit had been tried without the spacers; a 13.5 mm spacer change was made and reverted |
