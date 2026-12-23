#!/usr/bin/env bash
set -euo pipefail

dir="${1:-up}"
STATE="$HOME/.config/waybar/custom_modules/av/mode"
mode="volume"
if [ -f "$STATE" ]; then
  mode=$(cat "$STATE" 2>/dev/null || echo "volume")
fi

case "$mode" in
  brightness)
    if [ "$dir" = "up" ]; then
      brightnessctl -d amdgpu_bl1 set +5% >/dev/null
    else
      brightnessctl -d amdgpu_bl1 -n set 5%- >/dev/null
    fi
    ;;
  *)
    if [ "$dir" = "up" ]; then
      wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%+
    else
      wpctl set-volume -l 1.0 @DEFAULT_AUDIO_SINK@ 5%-
    fi
    ;;
esac
