#!/usr/bin/env bash
# Toggle DP-1 between landscape (0) and portrait 270° (3). Applies live and
# saves the choice in user.lua so it survives a reload/re-login.
CFG="$HOME/.config/hypr/config/user.lua"
cur=$(hyprctl monitors -j | jq -r '.[] | select(.name=="DP-1") | .transform')
if [ "$cur" = "3" ]; then new=0; msg="Landscape (0°)"; else new=3; msg="Portrait (270°)"; fi
sed -i -E "s/^(    transform = )[0-9]+,/\1$new,/" "$CFG"
hyprctl reload >/dev/null
noctalia msg notification-show "Display orientation" "$msg" >/dev/null 2>&1
