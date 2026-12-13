# shelf-cable-grommet

## Purpose
Finish the cable hole through the printer shelf (see `printer-shelf`): protect the printer
wiring from the cut wood edge and tidy the top surface. A slotted cap closes most of the
opening once the cables are through.

## Requirements
| Dimension / feature | Value | Notes |
|---------------------|-------|-------|
| Hole                | 1.5 in (38.1 mm) or 2 in (50.8 mm) hole saw | `hole_in`, pick at render time |
| Shelf thickness     | 19 mm (3/4") assumed | Sleeve is 16 mm long, so it works for boards ≥ 18 mm |
| Fit                 | Sleeve 0.3 mm under the hole; 8 crush ribs 0.5 mm proud | Pushes in by hand; ribs bite into the wood |
| Opening             | 33.8 mm (1.5 in) / 46.6 mm (2 in) | Connectors pass through with the cap off |
| Cap slot            | 16 mm, centre to edge | Cables sit in the slot; rotate the cap to the side they exit |

## Print
- Material: PETG
- Orientation: flange face-down (the visible face gets the smooth bed finish)
- Supports: none
- Render: `make render NAME=shelf-cable-grommet DEFS='-D hole_in=2'` for the 2 in hole
- Estimate (grommet + cap): 1.5 in: 8 g, ~44 min; 2 in: 12 g, ~1 h 7 min

## Revisions
| Date | Change | Why / result |
|------|--------|--------------|
| 2026-12-13 | Created | Cable hole will be 1.5 or 2 in |
| 2026-12-13 | Cap re-rendered with calibrated CLEARANCE_SNUG (0); 1.5 in default | Tolerance test v2 |
