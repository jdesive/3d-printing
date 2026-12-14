# shelf-psu-mount

## Purpose
Hold the Ender 3 Pro's MeanWell LRS-350-24 flat against the underside of the printer shelf
(see `printer-shelf`). Replaces `psu-wall-mount` (vertical on the wall).

## Concept
Two identical U-straps cradle the PSU's 115 × 30 mm cross-section. Each strap's **legs bolt
into the PSU's side M4 holes** (the two per side the printer frame used, ~152 mm apart), and its
**ears screw up into the shelf**. The PSU's weight sits on the strap bars and the M4 bolts, so
nothing depends on wood screws resisting pull-out alone. The straps go where the side holes
are, which keeps both PSU ends open: the fan sits at one short end and blows along the length
toward the terminal end.

## Requirements
| Dimension / feature | Value | Notes |
|---------------------|-------|-------|
| PSU                 | 215 × 115 × 30 mm (datasheet, case 207A) | 0.5 mm clearance each side / below |
| Side M4 holes       | 2 per side, ~152 mm apart; height assumed 15 mm (centred) | Leg slot ±4 mm absorbs the real height |
| PSU screws          | **M4 × 8** (4 mm leg + 4 mm in the PSU) | Datasheet max penetration on the side holes: **5 mm**. Never longer. |
| Wood screws         | 4 × #8 / 4 mm pan- or washer-head, ~5/8 in (16 mm) | ≤ shelf thickness − 3 mm |
| Airflow             | Both short ends unobstructed | Fan end + terminal end |
| Depth below shelf   | 35.5 mm | PSU 30 + clearance + 5 mm bar |

## Install
1. Loosely bolt both straps to the PSU (M4 × 8), PSU top cover facing down.
2. Hold the assembly against the shelf, mark and pilot the 4 ear holes, screw up.
3. Tighten the M4 bolts.

## Print
- Material: PETG; profile laid flat, extruded 20 mm (all loads along the layers)
- Supports: none
- Estimate (2 straps): 38 g, ~3 h

## Revisions
| Date | Change | Why / result |
|------|--------|--------------|
| 2026-12-13 | Created | Shelf plan: no panel, PSU screwed straight under the shelf |
| 2026-12-14 | Printed (PETG). First set broke on removal from cold glass; reprinted and removed with the bed heated — good | Use glue stick / warm-bed removal for PETG on glass |
