#!/usr/bin/env bash
# Slice a rendered design to G-code with PrusaSlicer.
# Usage: scripts/slice.sh <design-name> [profile] [extra prusa-slicer args]
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
name="${1:?usage: slice.sh <design-name> [profile] [prusa-slicer args]}"
profile="${2:-default}"
shift $(( $# >= 2 ? 2 : 1 ))
out="$root/designs/$name/out"
stl="$out/$name.stl"
ini="$root/config/slicer/$profile.ini"

[[ -f "$stl" ]] || { echo "error: $stl not found — run make render NAME=$name first" >&2; exit 1; }
[[ -f "$ini" ]] || { echo "error: profile $ini not found" >&2; exit 1; }
slicer="$(command -v prusa-slicer || command -v PrusaSlicer || true)"
[[ -n "$slicer" ]] || { echo "error: prusa-slicer not installed (see README Setup)" >&2; exit 1; }

gcode="$out/$name.gcode"
"$slicer" --export-gcode --load "$ini" --ensure-on-bed "$@" -o "$gcode" "$stl"

echo "==> $gcode"
# Summarise the slicer's estimates from the G-code footer.
grep -E '^; (estimated printing time \(normal mode\)|filament used \[(g|mm)\]|total layers count)' "$gcode" || true
