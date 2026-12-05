#!/usr/bin/env bash
# Super+F1: show ~/Desktop/Hyprland-Keybinds.md in a floating Ghostty window (R7rainz colours).
# Renders after the window has its final size, wraps to the terminal width, opens at the top. q closes.
F="$HOME/Desktop/Hyprland-Keybinds.md"
STYLE="$HOME/.config/glow/r7rainz.json"
sleep 0.3                                   # let Hyprland apply the float/size rule first
cols=$(tput cols 2>/dev/null || echo 120)
if command -v glow >/dev/null; then
    CLICOLOR_FORCE=1 glow -s "$STYLE" -w $((cols - 4)) "$F" | less -R +g
else
    less -R +g "$F"
fi
