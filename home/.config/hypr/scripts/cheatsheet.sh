#!/usr/bin/env bash
# Super+F1: keybind cheat sheet from ~/Desktop/Hyprland-Keybinds.md, in columns (cheatsheet.py). q closes.
sleep 0.3   # let the floating window reach its final size before reading the width
~/.config/hypr/scripts/cheatsheet.py | less -R -S +g
