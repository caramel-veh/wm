#!/usr/bin/env bash
set -euo pipefail

STATE="$HOME/.config/waybar/custom_modules/av/mode"
mode="volume"
if [ -f "$STATE" ]; then
  mode=$(cat "$STATE" 2>/dev/null || echo "volume")
fi

case "$mode" in
  brightness) mode="volume" ;;
  *) mode="brightness" ;;
esac

printf '%s\n' "$mode" > "$STATE"
