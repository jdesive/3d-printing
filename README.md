# 3d-printing

Agent-driven pipeline for designing, slicing and printing parts: **idea → OpenSCAD model →
STL → G-code → Klipper/Mainsail printer**.

## Quick start

```sh
make new NAME=phone-stand      # scaffold designs/phone-stand/
make render NAME=phone-stand   # -> designs/phone-stand/out/phone-stand.stl + preview.png
make slice NAME=phone-stand    # -> designs/phone-stand/out/phone-stand.gcode
make status                    # printer state via Moonraker
make print NAME=phone-stand    # upload + start (asks for confirmation)
```

Override parameters at render time: `make render NAME=tolerance-test DEFS='-D steps=6'`.
String values need inner quotes: `DEFS="-D 'part=\"template\"'"`.

## Setup

The agent runs in a kennel sandbox, so tools and network access are configured on the **host**:

1. **Tools** — in `.kennel/config.yaml` under `agent:`:

   ```yaml
   apt_packages: [openscad, prusa-slicer, xvfb, xauth, admesh]
   ```

   then `kennel init` and rebuild the container.

2. **Printer access** — in `.kennel/policy.yaml`, allow your Moonraker host:

   ```yaml
   rules:
     - host: 192.168.1.50      # or mainsail.local / printer hostname
       ports: [80, 7125]
       note: "Moonraker (Mainsail) on the printer"
   ```

3. **Printer config** — `cp config/printer.env.example config/printer.env` and set
   `MOONRAKER_URL`. If Moonraker requires an API key, prefer a kennel secret
   (`secrets:` in `.kennel/config.yaml`, `env: MOONRAKER_API_KEY`) over writing it to a file.

4. **Slicer profile** — `config/slicer/default.ini` is set up for the Ender 3 Pro (Klipper, glass
   bed, 240 °C nozzle cap). Filament overlays live alongside it (`FILAMENT=petg`). `slice.sh`
   rejects G-code above `MAX_NOZZLE_C` (240) / `MAX_BED_C` (110).

5. **Calibrate fits** — print `designs/tolerance-test` and update `CLEARANCE_*` in
   `lib/common.scad` with the smallest clearance that fits for your printer.

See `CLAUDE.md` for the agent's workflow and safety rules.
