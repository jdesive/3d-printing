# first-layer-test

## Purpose
First print on the freshly calibrated Ender 3 Pro: verify probe Z offset and bed mesh by
printing one 0.2 mm layer over a 50 × 50 mm area, plus 3 skirt loops to prime.

## Requirements
| Dimension / feature | Value | Notes |
|---------------------|-------|-------|
| Square              | 50 × 50 mm | Centered on the bed, well clear of the corner clips |
| Height              | 0.2 mm | One layer = first_layer_height |

## Print
- Material: whatever is loaded (PLA: default profile; PETG: `FILAMENT=petg`)
- Orientation: flat
- Supports: none
- Profile: default

## How to read it
Watch while it prints and adjust live with Z babystepping in Mainsail; then save the offset.
- Lines with gaps between them, round and easily lifted → nozzle too high.
- Rough, ridged, translucent or scraping → nozzle too low.
- Smooth, flat, lines fused, slightly squished → good.
- Different results in different corners → bed mesh / levelling issue rather than Z offset.

## Revisions
| Date | Change | Why / result |
|------|--------|--------------|
| 2026-12-13 | Created | First job from setup handoff |
| 2026-12-13 | Printed (2 failed attempts, then success) | First 2 tries: filament webbed, not sticking. G-code checked OK (single Z0.2, correct E/mm). Fixed on the printer side; first layer good |
