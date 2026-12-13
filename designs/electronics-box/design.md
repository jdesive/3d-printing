# electronics-box

## Purpose
Move the printer's electronics onto the wall behind the printer, next to the PSU: the
Raspberry Pi 4B (Mainsail/Klipper host) and the Creality 4.2.7 mainboard in one closed box,
plus the stock Ender 3 Pro screen in its own mount off to the side where it's easy to see
and reach. Everything except the screen is hidden; the Pi–mainboard USB stays inside the box.

## Concept (draft — needs measurements)
- **Box**: wall base with keyholes (same as the PSU mount) carrying both boards on standoffs,
  plus a screwed-on lid. The microSD slot is only needed for firmware flashing, so it's
  reached by taking the lid off rather than through an opening.
- **Cooling**: the 4.2.7's stepper drivers need airflow. Reuse the stock 40 mm 24 V case fan
  in the lid, blowing across the drivers, with vents on the opposite side.
- **Cables**: all printer wiring enters through the bottom (so dust doesn't fall in) via a
  slot with a strain-relief comb / zip-tie bar.
- **Screen**: separate wall bezel for the stock 12864 display + knob, connected by a longer
  10-pin ribbon (EXP3) cable.
- **Pi power**: TBD (see questions).

## Requirements
| Dimension / feature | Value | Notes |
|---------------------|-------|-------|
| Raspberry Pi 4B     | 85 × 56 mm, holes 58 × 49 mm, M2.5, 3.5 mm from edges | Official mechanical drawing |
| 4.2.7 mainboard     | **TBD — measure** | Outline, hole spacing, hole size, connector edges |
| Ender 3 Pro screen  | **TBD — measure** | Board outline, holes, display window, knob position |
| Case fan            | 40 × 40 mm, 24 V (stock) | Confirm size on your unit |
| Wall fasteners      | Drywall anchors, keyholes | Same as psu-wall-mount |
| Bed limit           | Each printed part ≤ ~215 × 215 mm | Glass bed clips |

## Wiring to extend (printer → wall box)
The mainboard moving ~0.5–1 m away means extending every lead that plugs into it. With the
printer directly in front of the wall, budget ~1 m per lead plus slack.

| Lead | Notes |
|------|-------|
| X, Y, Z (×2 for dual Z), E steppers | 4-wire extensions; Z may use a splitter |
| X, Y endstops (Z uses the CR Touch) | 2-wire |
| CR Touch | 5-wire; keep away from stepper cables if possible |
| Hotend heater | **Heavier gauge (≥ 18 AWG)**, proper crimps — a bad joint here is a fire risk |
| Hotend thermistor | Twisted pair |
| Bed heater | **Highest current (~10 A): ≥ 14–16 AWG**, crimped, strain-relieved at both ends |
| Bed thermistor | Twisted pair |
| Part-cooling fan, hotend fan | 2-wire |
| 24 V from PSU | Short run — the PSU is next to the box |

## Open questions
1. **4.2.7 board**: outline size, mounting-hole spacing (and screw size), and which edges
   have connectors. A photo with a ruler is ideal.
2. **Screen**: outline of the screen's circuit board, its mounting holes, and where the
   display window and knob sit. Photo of the back with a ruler is ideal.
3. **Pi power**: a 24 → 5 V buck converter inside the box fed from the PSU (tidy, one less
   wall plug), or the official USB-C power adapter?
4. **Layout on the wall**: box beside the PSU or above/below it? And which side should the
   screen go on?

## Revisions
| Date | Change | Why / result |
|------|--------|--------------|
| 2026-12-13 | Created | Draft spec; user chose Pi + mainboard + screen on the wall |
| 2026-12-13 | **Superseded** by shelf-pi-mount + mainboard mount (see printer-shelf) | Printer shelf plan; kept for reference |
