#!/usr/bin/env bash
set -euo pipefail

STATE="$HOME/.config/waybar/custom_modules/nightlight/level"
LEVELS=(5000 4000 3000 2000)

current=0
if [ -f "$STATE" ]; then
  current=$(cat "$STATE" 2>/dev/null || echo 0)
fi
case "$current" in
  0|1|2|3|4) ;;
  *) current=0 ;;
esac

next=$(( (current + 1) % 5 ))
echo "$next" > "$STATE"

pkill -x wlsunset 2>/dev/null || true

if [ "$next" -ne 0 ]; then
  temp="${LEVELS[$((next - 1))]}"
  wlsunset -t "$temp" -T "$((temp + 1))" >/dev/null 2>&1 &
  disown
fi
