# tolerance-test

## Purpose
Calibrate fit clearances for this printer/filament. Results feed `CLEARANCE_*` in
`lib/common.scad`, which every other design uses.

## Requirements
| Dimension / feature | Value | Notes |
|---------------------|-------|-------|
| Peg / hole nominal  | 10 mm | Pegs exact; holes = nominal + 2 × (HOLE_COMP + clearance) |
| Clearance steps     | −0.03 – 0.12 mm per side, 0.03 steps (v2) | Labelled next to each hole |

## Print
- Material: PETG (repeat per material if fits differ) — `make slice NAME=tolerance-test FILAMENT=petg`
- Orientation: as modelled, flat on bed
- Supports: none
- Profile: default

## How to read results
1. Try every peg in each hole, tightest label first.
2. First one that pushes in by hand → `CLEARANCE_SNUG`.
3. First one that spins freely → `CLEARANCE_LOOSE`.
4. If even 0.0 is loose, reduce `HOLE_COMP` instead.

## Revisions
| Date | Change | Why / result |
|------|--------|--------------|
| 2026-12-12 | Created | Initial calibration part |
| 2026-12-13 | Sliced for PETG on Ender 3 Pro profile | 13.5 g, ~1 h 51 m; awaiting fit results |
| 2026-12-13 | v1 printed (PETG): every peg fits every hole; "0" (Ø10.3 with HOLE_COMP 0.15) loose and wobbly, "0.5" very sloppy | Holes print true-to-size or slightly over on this printer |
| 2026-12-13 | v2: HOLE_COMP 0.15 → 0 in lib; steps −0.03…0.12 by 0.03; pegs 8 → 6 mm | Bracket the tight end that v1 skipped. 12.5 g, ~1 h 42 m |
| 2026-12-13 | v2 printed (PETG): all pegs fit; "−0.03" hard to pull back out, "0" best hand fit, "0.03" spins freely | Set CLEARANCE_PRESS −0.03, SNUG 0, LOOSE 0.03. Screw holes use separate SCREW_CLEARANCE 0.2 |
