#!/usr/bin/env bash
STATE="$HOME/.config/waybar/custom_modules/nightlight/level"
LEVELS=(5000 4000 3000 2000)
LABELS=("light" "medium" "warm" "very warm")

current=0
if [ -f "$STATE" ]; then
  current=$(cat "$STATE" 2>/dev/null || echo 0)
fi
case "$current" in
  0|1|2|3|4) ;;
  *) current=0 ;;
esac

if [ "$current" -eq 0 ] || ! pgrep -x wlsunset >/dev/null; then
  printf '{"text":"󰖔","class":"off","tooltip":"Night light: off (click for light 5000K)"}\n'
else
  printf '{"text":"󰖨","class":"on","tooltip":"Night light: %s (%sK)"}\n' "${LABELS[$((current - 1))]}" "${LEVELS[$((current - 1))]}"
fi
