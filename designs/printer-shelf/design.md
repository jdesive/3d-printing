# printer-shelf

Umbrella project: the wall-mounted printer shelf from the mockups in `ref/`. The shelf itself
(wood) is built, not printed; this folder holds the overall spec. Printed parts are their own
designs (`designs/<part>/`) and are listed below.

## Concept (from ref/office_corner_v3.jpg, ref/shelf_underside_plan.png)
- **Shelf**: 28 × 22 in (711 × 559 mm) wood, on 2 wall brackets 16 in (406 mm) apart — stud
  spacing. The Ender 3 Pro sits on top.
- **Under the shelf**: PSU, 4.2.7 mainboard and Pi 4 screwed straight to the shelf's underside
  (no panel — dropped 2026-12-13), hidden from view. 24 V PSU → mainboard, USB mainboard → Pi.
- **Cable hole**: 1.5 or 2 in, rear right, near the wall, between the brackets: printer wiring
  goes down through the shelf to the mainboard.
- **Power**: PSU mains lead runs left along the wall to the outlet.
- **Screen**: no apron (dropped 2026-12-13). The stock screen goes in a small printed housing
  under the shelf, front face flush with the front edge, on a longer ribbon cable. The
  screen PCB is taller than the display window — size from measurements.
- **Sides open**, so air can flow under the shelf. Keep the space under the shelf as shallow
  as possible.
- **Spools**: above the printer on a wall shelf and a rod (wood + rod, not printed); filament
  runs down to the extruder.

## Printed parts (proposed)
| Part | Status | Notes |
|------|--------|-------|
| `shelf-psu-mount` | v1 done | Two U-straps; legs bolt into the PSU side M4 holes, ears screw to the shelf. Replaces `psu-wall-mount` |
| `shelf-pi-mount` | v1 done | Plate + standoffs, slotted wood-screw tabs |
| `shelf-mainboard-mount` | v1 done, holes verified | Fan duct for the stock 40 mm fan. 5 standoffs from caliper measurements + 9-min hole-check template. Replaces `electronics-box` |
| Screen housing | New | Under the front edge, face flush with it; needs screen PCB measurements |
| `shelf-cable-grommet` | v1 done | 1.5 or 2 in hole, crush-rib fit, slotted cap |
| PTFE guide | Optional | Spool rod → extruder |
| `spool-wall-mount` | Parked | Replaced by wood + rod per user |
| XT60 dock | Likely dropped | PSU and mainboard are now side by side under the shelf |

## Inspiration (searched 2026-12-13)
- Electronics off the printer: kageiit "Voron themed electronics enclosure" (Printables
  385532), iliketodesign enclosure (Thingiverse 5232610, has 4.2.7 + Pi 4 + MeanWell + buck),
  sgsunder external box (Printables 226631, PSU fan cools mainboard). Note from matt_sculley
  (Thingiverse 5175451): stock mainboard fan is on the part-fan PWM, off when the part fan is.
- 4.2.7 mounting: ZiggyR "Creality 4.2.7 Support" (Printables 573042), M3 screws; DIN-rail
  mount variant exists.
- Pi 4 to wood: harmjan plate (Printables 891380, slotted wood-screw holes, M2.5 standoffs).
- Screen: BMansur94 bezel (Thingiverse 5408616), franzolielectronics display enclosure
  (Printables 427787), 3D Sourcerer external LCD mount (Printables 92865).
- Spool rods: Layer Labs two-dowel wall shelf (Printables 126463), Overall Makerworks
  ¾" conduit bracket (Printables 411275).

## Open questions
1. ~~Apron~~ → dropped; small flush screen housing instead.
2. ~~Panel~~ → none; everything screws straight to the shelf.
3. ~~Height~~ → as shallow as possible.
4. ~~Cable hole~~ → 1.5 or 2 in.
5. ~~Airflow~~ → sides open. Still power the driver fan from 24 V directly, not the
   part-fan PWM.
6. Screen PCB outline, mounting holes, display window and knob positions (photo with a ruler).
7. 4.2.7 mounting-hole spacing (board 102 × 70 mm). Hole pattern is the same as the 4.2.2.

## Revisions
| Date | Change | Why / result |
|------|--------|--------------|
| 2026-12-13 | Created from Claude chat mockups | Shelf brings PSU, electronics and screen together |
| 2026-12-13 | Apron dropped; cable hole 1.5/2 in; grommet v1 | User answers |
| 2026-12-13 | Panel dropped; PSU straps + Pi plate v1 | Parts screw straight under the shelf |
