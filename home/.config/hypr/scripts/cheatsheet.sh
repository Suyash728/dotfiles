#!/usr/bin/env bash
# Super+F1: show ~/Desktop/Hyprland-Keybinds.md in a floating Ghostty window.
# glow renders the Markdown tables; falls back to less if glow isn't installed. q closes.
F="$HOME/Desktop/Hyprland-Keybinds.md"
if command -v glow >/dev/null; then
    exec glow -p -w 120 "$F"
else
    exec less -R "$F"
fi
