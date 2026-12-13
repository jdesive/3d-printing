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
5. **Print.** `make print NAME=<name>` uploads and starts the job.

## Rules

- **Never start a print without explicit user confirmation for that specific job.** A print
  runs heaters and motors unattended. Always run `scripts/moonraker.sh status` first and
  confirm the printer is idle, the right filament is loaded, and the bed is clear.
- Upload-only (`scripts/moonraker.sh upload`) is safe to do without confirmation.
- Design for FDM: prefer flat bottoms, avoid overhangs > 45° without supports, minimum wall
  2 × nozzle width (0.8 mm for 0.4 nozzle), min feature ~1 mm, holes printed vertically come
  out undersized — use `hole()` from the lib which adds clearance.
- Fits come from `lib/common.scad` constants (`CLEARANCE_*`). Update them from the
  `tolerance-test` results for the user's actual printer rather than ad-hoc tweaks.
- Keep `design.md` revision log current: what changed and why, especially after a failed
  or test print.
- Generated files (`out/`) are gitignored; the `.scad` source is the source of truth.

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
`gcode_label_objects = 1`, and `M190 S0`/`M109 S0` before `PRINT_START` to stop duplicate
heat-up. A full OpenSCAD render takes ~40 s for a moderately detailed part.
