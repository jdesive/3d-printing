#!/usr/bin/env bash
# Minimal Moonraker (Mainsail/Klipper) client.
#
# Usage: scripts/moonraker.sh <command> [args]
#   info                      Klipper + Moonraker connection info
#   status                    Printer state, job progress, temperatures
#   files                     List G-code files on the printer
#   upload <file.gcode>       Upload to $MOONRAKER_UPLOAD_DIR (does not print)
#   print <file.gcode> [--yes]  Upload and start; asks for confirmation unless --yes
#   start <remote-path> [--yes] Start a file already on the printer
#   pause | resume | cancel   Control the current job
#
# Config: config/printer.env or environment (MOONRAKER_URL, MOONRAKER_API_KEY, MOONRAKER_UPLOAD_DIR).
set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
# Environment variables take precedence over the file.
env_url="${MOONRAKER_URL:-}" env_key="${MOONRAKER_API_KEY:-}" env_dir="${MOONRAKER_UPLOAD_DIR:-}"
[[ -f "$root/config/printer.env" ]] && source "$root/config/printer.env"
MOONRAKER_URL="${env_url:-${MOONRAKER_URL:-}}"
MOONRAKER_API_KEY="${env_key:-${MOONRAKER_API_KEY:-}}"
MOONRAKER_UPLOAD_DIR="${env_dir:-${MOONRAKER_UPLOAD_DIR:-agent}}"

die() { echo "error: $*" >&2; exit 1; }

api() { # api <METHOD> <path> [curl args...]
  [[ -n "$MOONRAKER_URL" ]] || die "MOONRAKER_URL not set (see config/printer.env.example)"
  local method="$1" path="$2"; shift 2
  local auth=()
  [[ -n "$MOONRAKER_API_KEY" ]] && auth=(-H "X-Api-Key: $MOONRAKER_API_KEY")
  curl -fsS --max-time 60 -X "$method" "${auth[@]}" "$@" "${MOONRAKER_URL%/}$path" \
    || die "request failed: $method $path"
}

query_state() {
  api GET "/printer/objects/query?webhooks&print_stats&virtual_sdcard&extruder&heater_bed"
}

require_idle() {
  local s klippy job
  s="$(query_state)"
  klippy="$(jq -r '.result.status.webhooks.state' <<<"$s")"
  job="$(jq -r '.result.status.print_stats.state' <<<"$s")"
  [[ "$klippy" == ready ]] || die "Klipper is '$klippy', not ready"
  case "$job" in standby|complete|cancelled|error) ;; *) die "printer is busy (job state: $job)";; esac
}

confirm() { # confirm <message> <args...> — passes if --yes is among args
  local msg="$1"; shift
  for a in "$@"; do [[ "$a" == --yes ]] && return 0; done
  [[ -t 0 ]] || die "refusing to start a print non-interactively without --yes"
  read -r -p "$msg [y/N] " reply
  [[ "$reply" =~ ^[Yy]$ ]] || die "aborted"
}

do_upload() { # prints the remote path
  local file="$1"
  [[ -f "$file" ]] || die "$file not found"
  api POST /server/files/upload -F "root=gcodes" -F "path=$MOONRAKER_UPLOAD_DIR" -F "file=@$file" >/dev/null
  echo "$MOONRAKER_UPLOAD_DIR/$(basename "$file")"
}

do_start() {
  local remote="$1"; shift
  require_idle
  confirm "Start printing '$remote' on $MOONRAKER_URL?" "$@"
  api POST "/printer/print/start?filename=$(jq -rn --arg f "$remote" '$f|@uri')" >/dev/null
  echo "started: $remote"
}

cmd="${1:-}"; shift || true
case "$cmd" in
  info)
    api GET /server/info | jq '.result | {klippy_state, moonraker_version, components}'
    api GET /printer/info | jq '.result | {state, state_message, hostname, software_version}'
    ;;
  status)
    query_state | jq '.result.status | {
      klipper: .webhooks.state,
      job: .print_stats.state,
      file: .print_stats.filename,
      progress_pct: ((.virtual_sdcard.progress // 0) * 100 | floor),
      elapsed_min: ((.print_stats.print_duration // 0) / 60 | floor),
      extruder: "\(.extruder.temperature|floor)/\(.extruder.target|floor) °C",
      bed: "\(.heater_bed.temperature|floor)/\(.heater_bed.target|floor) °C"
    }'
    ;;
  files)
    api GET "/server/files/list?root=gcodes" | jq -r '.result[] | "\(.modified|todate)  \(.path)"' | sort -r
    ;;
  upload)
    remote="$(do_upload "${1:?usage: upload <file.gcode>}")"
    echo "uploaded: $remote"
    ;;
  print)
    file="${1:?usage: print <file.gcode> [--yes]}"; shift
    require_idle
    remote="$(do_upload "$file")"
    echo "uploaded: $remote"
    do_start "$remote" "$@"
    ;;
  start)
    remote="${1:?usage: start <remote-path> [--yes]}"; shift
    do_start "$remote" "$@"
    ;;
  pause|resume|cancel)
    api POST "/printer/print/$cmd" >/dev/null && echo "$cmd: ok"
    ;;
  *)
    sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'
    [[ -z "$cmd" ]] || exit 1
    ;;
esac
