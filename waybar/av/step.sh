#!/usr/bin/env bash
set -euo pipefail

STATE="$HOME/.config/waybar/custom_modules/av/mode"
mode="volume"
if [ -f "$STATE" ]; then
  mode=$(cat "$STATE" 2>/dev/null || echo "volume")
fi

get_volume() {
  local out vol muted pct icon
  out=$(wpctl get-volume @DEFAULT_AUDIO_SINK@ 2>/dev/null || echo "Volume: 0")
  vol=$(awk '{print $2}' <<<"$out")
  pct=$(awk -v v="$vol" 'BEGIN { printf "%d", (v * 100) + 0.5 }')
  if grep -q '\[MUTED\]' <<<"$out"; then
    muted=1
  else
    muted=0
  fi
  if [ "$muted" -eq 1 ] || [ "$pct" -eq 0 ]; then
    icon=""
  elif [ "$pct" -lt 50 ]; then
    icon=""
  else
    icon=""
  fi
  printf '%s|%s|%s\n' "$pct" "$muted" "$icon"
}

get_brightness() {
  local out pct icon
  out=$(brightnessctl -m -d amdgpu_bl1 2>/dev/null || true)
  if [ -n "$out" ]; then
    pct=$(awk -F, '{gsub(/%/,"",$4); print $4}' <<<"$out")
  else
    pct="?"
  fi
  case "$pct" in
    ''|*[!0-9]*) icon="󰃠" ;;
    *)
      if [ "$pct" -lt 34 ]; then
        icon="󰃞"
      elif [ "$pct" -lt 67 ]; then
        icon="󰃟"
      else
        icon="󰃠"
      fi
      ;;
  esac
  printf '%s|%s\n' "$pct" "$icon"
}

IFS='|' read -r v_pct v_muted v_icon <<<"$(get_volume)"
IFS='|' read -r b_pct b_icon <<<"$(get_brightness)"

if [ "$v_muted" -eq 1 ]; then
  v_tip="Volume: ${v_pct}% (muted)"
else
  v_tip="Volume: ${v_pct}%"
fi
b_tip="Brightness: ${b_pct}%"

if [ "$mode" = "brightness" ]; then
  text="${b_icon} ${b_pct}%"
  class="brightness"
  tip="Mode: brightness (click to switch to volume)
${b_tip}
${v_tip}"
else
  mode="volume"
  if [ "$v_muted" -eq 1 ]; then
    text=" ${v_pct}%"
  else
    text="${v_icon} ${v_pct}%"
  fi
  if [ "$v_muted" -eq 1 ]; then
    class="volume muted"
  else
    class="volume"
  fi
  tip="Mode: volume (click to switch to brightness)
${v_tip}
${b_tip}"
fi

# JSON escape newlines for tooltip
tip=${tip//$'\n'/\\n}
printf '{"text":"%s","class":"%s","tooltip":"%s"}\n' "$text" "$class" "$tip"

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
