# shelf-pi-mount

## Purpose
Hold the Raspberry Pi 4B (Mainsail/Klipper host) under the printer shelf (see `printer-shelf`),
next to the 4.2.7 mainboard; the USB cable between them stays under the shelf.

## Concept
Flat plate screwed to the shelf with 4 slotted wood-screw holes (slots let the Pi be squared
up). The Pi hangs below on 4 standoffs, bare underside toward the plate, components and ports
facing the floor. Open window in the plate for airflow.

## Requirements
| Dimension / feature | Value | Notes |
|---------------------|-------|-------|
| Pi 4B               | 85 × 56 mm, holes 58 × 49 mm, M2.5 | Official mechanical drawing |
| Pi screws           | 4 × M2.5 × 6 self-tapping into 2.2 mm pilots | Or set `m25_pilot = 3.5` for heat-set inserts |
| Standoff height     | 6 mm | Clears the underside (SD slot, solder joints) |
| Wood screws         | 4 × #8 / 4 mm pan-head, ~1/2 in | Slots allow ±3 mm |
| Depth below shelf   | ~9 mm + Pi (~20 mm with ports) | |

## Print
- Material: PETG; plate down, standoffs up; no supports
- Estimate: 12 g, ~1 h 22 m

## Revisions
| Date | Change | Why / result |
|------|--------|--------------|
| 2026-12-13 | Created | Shelf plan: Pi screwed straight under the shelf |
| 2026-12-14 | Printed | |
