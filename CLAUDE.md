# 3D Printing Agent — Working Guide

This repo is a design-to-print pipeline. The agent takes an idea, turns it into a parametric
model, renders and checks it, slices it, and (when connected and authorised) sends it to a
Klipper printer through Moonraker (the API behind Mainsail).

## Pipeline

```
idea ──► designs/<name>/design.md ──► model.scad ──► out/*.stl + preview.png ──► out/*.gcode ──► printer
         (spec)                       (OpenSCAD)     make render                 make slice       make print
```

1. **Spec first.** `make new NAME=<kebab-name>` copies `designs/_template`. Fill in `design.md`:
   purpose, critical dimensions, mating parts, material, print orientation. Ask the user about
   anything that changes the geometry (dimensions, fit, load direction) instead of guessing.
2. **Model.** Write `model.scad`. All dimensions are named parameters at the top, in mm.
   Use `lib/common.scad` for tolerances, holes, inserts and rounded shapes.
3. **Render & review.** `make render NAME=<name>` produces `out/<name>.stl` and `out/preview.png`.
   Read the PNG to visually check the model before going further. `make check` reports
   whether the mesh is manifold (needs `admesh`).
4. **Slice.** `make slice NAME=<name>` uses PrusaSlicer CLI with `config/slicer/$(PROFILE).ini`.
   Report estimated time and filament use from the G-code header.
5. **Hand off.** The sandbox gateway blocks private LAN addresses, so the agent cannot reach
   the printer. Tell the user which file to upload; they run `make upload NAME=<name>` (or
   `scripts/moonraker.sh upload <file>`) on the host and start the print themselves.

## Rules

- **The user starts prints.** Never start a print, heat, move axes, change `printer.cfg` or
  flash firmware without the user's explicit OK for that specific action. They start prints
  themselves and watch the first layer.
- Uploading G-code to Moonraker is allowed without confirmation (when reachable).
- Ask which filament is loaded before slicing for a print; don't assume.
- Design for FDM: prefer flat bottoms, avoid overhangs > 45° without supports, minimum wall
  2 × nozzle width (0.8 mm for 0.4 nozzle), min feature ~1 mm, holes printed vertically come
  out undersized — use `hole()` from the lib which adds clearance.
- Fits come from `lib/common.scad` constants (`CLEARANCE_*`). Update them from the
  `tolerance-test` results for the user's actual printer rather than ad-hoc tweaks.
- Keep `design.md` revision log current: what changed and why, especially after a failed
  or test print.
- Generated files (`out/`) are gitignored; the `.scad` source is the source of truth.

## Printer

Ender 3 Pro — Klipper + Mainsail on a Raspberry Pi 4 (`http://ender3pro.local`), Creality 4.2.7
board (STM32F103), CR Touch, dual Z, direct drive, 0.4 mm nozzle, 1.75 mm filament.

- Glass bed 235 × 235, Z 250. Keep parts clear of the corner clips (stay roughly within the
  central 200 × 200 mm).
- **Nozzle never above 240 °C** (PTFE-lined hotend). Bed ≤ 110 °C. Accel limit 1000 mm/s².
  `scripts/slice.sh` enforces the temperature limits and deletes G-code that exceeds them.
- Start/end G-code lives in `config/slicer/default.ini` (from the setup handoff): heats the bed,
  `G28`, `BED_MESH_PROFILE LOAD=default`, heats the nozzle. There is no `PRINT_START` macro.
- Calibration state (2026-12-12): homing, probe, Z offset, bed mesh (range 0.43 mm) and
  extruder steps done; first layer verified 2026-12-13 (`first-layer-test`). Not yet tuned:
  pressure advance, flow, retraction (1 mm is a starting value).
- PETG starting point: bed 70 °C, nozzle within the spool's range, max 240 °C.

## Layout

| Path | Purpose |
|------|---------|
| `designs/<name>/` | One folder per part: `design.md`, `model.scad`, `out/` (generated) |
| `designs/_template/` | Starting point for new designs |
| `lib/` | Shared OpenSCAD modules (`include <../../lib/common.scad>` — `use` would drop the constants) |
| `config/slicer/` | PrusaSlicer `.ini` profiles; `PROFILE=` selects one |
| `config/printer.env` | Moonraker URL / API key (gitignored; copy from `.example`) |
| `scripts/` | `render.sh`, `slice.sh`, `moonraker.sh`, `new-design.sh` |

## Environment

Runs inside a kennel sandbox: `.devcontainer/`, `.kennel/`, `.idea/` are read-only to the agent
and network egress is allowlisted. Required tools (openscad, prusa-slicer, xvfb, admesh) and the
printer's host must be added by the user in `.kennel/config.yaml` / `.kennel/policy.yaml` —
see README "Setup". Scripts print a clear error if a tool is missing.

Installed: OpenSCAD 2021.01, PrusaSlicer 2.5.0 (Debian). PrusaSlicer 2.5 predates the `klipper`
G-code flavor and `firmware` object labels, so profiles use `gcode_flavor = marlin2`,
`gcode_label_objects = 1`, and `machine_limits_usage = time_estimate_only`. Because the start
G-code contains `M190`/`M109`, PrusaSlicer doesn't insert its own heat-up. A full OpenSCAD
render takes ~40 s for a moderately detailed part.
