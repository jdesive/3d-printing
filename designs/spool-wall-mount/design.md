# spool-wall-mount

## Purpose
Wall-mounted holder for one 1 kg filament spool, above the printer. Print one set per spool
and hang them side by side. Low drag for the direct-drive extruder pulling from a distance.

## Concept
- **Holder** (`part="holder"`): wall plate with 2 keyholes and a 30 × 24 mm arm sticking
  straight out. Two 608 bearings sit in slots in the arm top, standing 8 mm proud, so the
  spool's hub rolls on the bearings, not the plastic. A 45°-ramped lip at the tip stops the
  spool walking off.
- **Axle pins** (`part="pin"`, ×2): printed 7.85 mm pins through the bearings; they drop into
  grooves open at the top and the spool's weight holds them down. No tools, no extra hardware.
- **PTFE guide** (`part="guide"`): separate small wall part (2 screws) with a vertical hole for
  a 4 mm OD PTFE tube, 43 mm out from the wall to line up under the spool's centre. Mount it
  wherever the filament path to the printer works best.

## Requirements
| Dimension / feature | Value | Notes |
|---------------------|-------|-------|
| Spool               | Ø200 flange, ≤ 75 mm wide, hub hole ≥ 50 mm | Standard 1 kg spools (most hubs 52–56 mm) |
| Bearings            | 2 × 608 (22 × 7 mm, 8 mm bore) per holder | Skateboard bearings |
| Spool space         | 81 mm between plate and lip ramp | |
| Loading             | Hub (≥ 50 mm) passes over arm + 12 mm lip | Enforced by `assert` in the model |
| Arm strength        | ~0.35 MPa bending at root with a 1 kg spool | Far below PETG layer strength; no gusset needed (one would hit the spool) |
| Wall fasteners      | 2 × #8 / 4 mm screws in drywall anchors (holder), 2 × 4 mm countersunk (guide) | Keyholes from `lib/common.scad` |
| Spacing             | ≥ 210 mm between holders, centre to centre | 200 mm spools + finger room |

## Install
1. Fit anchors for the keyholes 72 mm apart vertically; the arm top ends up 31 mm below the upper
   screw. Leave screw heads ~3 mm proud. Hang the holder: in through the round holes,
   slide down.
2. Push a pin through each bearing and drop them into the slots.
3. Slide the spool over the lip onto the bearings.
4. Mount the guide below the spool, run PTFE tube from it to the extruder. If the tube is
   loose in the 4.2 mm hole, a wrap of tape fixes it.

## Print
- Material: PETG (`FILAMENT=petg`)
- Orientation: as modelled — plate on the bed, arm straight up (layers across the arm; see
  strength note). Lip ramp is 45°, no supports.
- Profile: default (3 perimeters, 20% infill)
- Estimate per set (holder + 2 pins + guide): 60 g, ~5 h 38 m
- Check pins in a 608 before printing more sets; adjust `pin_d` if too tight/loose.

## Revisions
| Date | Change | Why / result |
|------|--------|--------------|
| 2026-12-13 | Created | Bearing roller arm + PTFE guide, user choices |
| 2026-12-13 | v1 model | Dropped gusset (collides with spool), shortened arm + chamfer so hub clears lip, split PTFE guide off (plate 183 → 104 mm, 84 → 60 g) |
| 2026-12-13 | **Superseded** by wood shelf + rod (user) (see printer-shelf) | Printer shelf plan; kept for reference |
