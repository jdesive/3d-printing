# tolerance-test

## Purpose
Calibrate fit clearances for this printer/filament. Results feed `CLEARANCE_*` in
`lib/common.scad`, which every other design uses.

## Requirements
| Dimension / feature | Value | Notes |
|---------------------|-------|-------|
| Peg / hole nominal  | 10 mm | Pegs exact; holes = nominal + HOLE_COMP + clearance (per side) |
| Clearance steps     | 0.0 – 0.5 mm | Labelled next to each hole |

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
