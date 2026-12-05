#!/usr/bin/env bash
# Health check for the Hyprland + Noctalia setup. Read-only: changes nothing.
# Run inside a Hyprland session:  ~/hypr-setup/doctor.sh
set -u
G=$'\e[32m'; R=$'\e[31m'; Y=$'\e[33m'; D=$'\e[2m'; N=$'\e[0m'
fails=0
ok()   { printf "  ${G}✓${N} %s\n" "$1"; }
bad()  { printf "  ${R}✗${N} %s\n" "$1"; fails=$((fails+1)); }
warn() { printf "  ${Y}!${N} %s\n" "$1"; }
info() { printf "  ${D}·${N} %s\n" "$1"; }
running() { pgrep -x "$1" >/dev/null || pgrep -f "$2" >/dev/null; }

echo "== Hyprland"
if [ -z "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]; then
  bad "not inside a Hyprland session (most checks need it)"
else
  ok "$(hyprctl version | head -1 | cut -c1-60)"
fi
if out=$(Hyprland --verify-config -c "$HOME/.config/hypr/hyprland.lua" 2>&1) && echo "$out" | grep -q "config ok"; then
  ok "config parses (hyprland.lua + user.lua + user-binds.lua)"
else
  bad "config check failed:"; echo "$out" | tail -5 | sed 's/^/      /'
fi
if [ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]; then
  e=$(hyprctl configerrors 2>/dev/null | grep -v '^\s*$')
  [ -z "$e" ] && ok "no runtime config errors" || { bad "runtime config errors:"; echo "$e" | sed 's/^/      /'; }
  [ "$(hyprctl getoption general:allow_tearing | awk 'NR==1{print $2}')" = "false" ] \
    && ok "tearing off (fix for the gaming-workspace freeze on NVIDIA)" || warn "allow_tearing is on (caused freezes on NVIDIA)"
  info "binds loaded: $(hyprctl binds -j | python3 -c 'import json,sys;print(len(json.load(sys.stdin)))')"
fi

echo "== Monitor"
if [ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]; then
  hyprctl monitors -j | python3 -c '
import json,sys
for m in json.load(sys.stdin):
    hz=m["refreshRate"]; good=hz>=179.5
    mark="  \033[32m✓\033[0m " if good else "  \033[31m✗\033[0m "
    note="" if good else " (expected 180)"
    print(mark+"%s %dx%d @ %.1f Hz%s  scale %s  vrr %s  transform %s" % (m["name"],m["width"],m["height"],hz,note,m["scale"],m["vrr"],m["transform"]))
' || bad "could not read monitors"
  hyprctl monitors -j | python3 -c 'import json,sys;sys.exit(0 if all(m["refreshRate"]>=179.5 for m in json.load(sys.stdin)) else 1)' || fails=$((fails+1))
fi

echo "== Noctalia"
if pid=$(pgrep -xo noctalia); then
  ok "running (pid $pid)"
  noctalia config validate >/dev/null 2>&1 && ok "config valid" || bad "noctalia config validate failed"
  pl=$(noctalia msg plugins list 2>/dev/null)
  for p in local/statbars local/wintitle noctalia/screen_recorder; do
    echo "$pl" | grep -q "^$p .*enabled" && ok "plugin $p enabled" || bad "plugin $p not enabled  (fix: noctalia msg plugins enable $p)"
  done
else
  bad "noctalia not running (start: uwsm app -- noctalia)"
fi

echo "== Portals"
for p in xdg-desktop-portal xdg-desktop-portal-hyprland xdg-desktop-portal-gtk xdg-desktop-portal-kde; do
  pgrep -f "/usr/lib/$p\$" >/dev/null && ok "$p" || bad "$p not running"
done
[ -f "$HOME/.config/xdg-desktop-portal/hyprland-portals.conf" ] && ok "hyprland-portals.conf present" || bad "hyprland-portals.conf missing"

echo "== Polkit / keyring / menus"
pgrep -x polkitd >/dev/null && ok "polkitd running (agent = Noctalia built-in; test: pkexec true)" || bad "polkitd not running"
own=$(busctl --user status org.freedesktop.secrets 2>/dev/null | sed -n 's/^Comm=//p')
[ -n "$own" ] && ok "Secret Service owned by $own (shared with KDE)" || bad "no Secret Service (clipboard history won't persist)"
secret-tool search application noctalia >/dev/null 2>&1 && ok "Noctalia storage key in keyring" || warn "Noctalia storage key not found in keyring"
# Session env as apps launched by Hyprland/uwsm see it (not this terminal's possibly older env)
senv=$(systemctl --user show-environment)
mp=$(echo "$senv" | sed -n 's/^XDG_MENU_PREFIX=//p')
[ "$mp" = "arch-" ] && ok "XDG_MENU_PREFIX=arch- (Dolphin Open With)" || bad "XDG_MENU_PREFIX='$mp' (expected arch-; re-login)"
echo "$senv" | grep -q "^XDG_CONFIG_DIRS=$HOME/.config/kdedefaults" \
  && ok "XDG_CONFIG_DIRS includes kdedefaults (kded6 keeps shared GTK files as KDE wrote them)" \
  || bad "XDG_CONFIG_DIRS lacks ~/.config/kdedefaults (kded6 may rewrite shared GTK settings)"
qt=$(echo "$senv" | sed -n 's/^QT_QPA_PLATFORMTHEME=//p')
[ "$qt" = "kde" ] && ok "Qt theme = kde (dark KDE apps)" || bad "QT_QPA_PLATFORMTHEME='$qt' (expected kde; re-login). qt6ct makes Dolphin/Kate white"
gi=$(sed -n 's/^gtk-icon-theme-name=//p' "$HOME/.config/gtk-3.0/settings.ini" 2>/dev/null)
ki=$(sed -n '/^\[Icons\]/,/^\[/s/^Theme=//p' "$HOME/.config/kdedefaults/kdeglobals" 2>/dev/null)
[ -z "$ki" ] || [ "$gi" = "$ki" ] && ok "shared GTK icon theme = $gi (matches KDE)" || bad "shared GTK icon theme '$gi' differs from KDE's '$ki'"

echo "== Apps / extras"
pgrep -x kdeconnectd >/dev/null && warn "kdeconnectd running (you turned it off for Hyprland)" || ok "KDE Connect off in Hyprland (your choice)"
for a in steam discord Telegram; do pgrep -x "$a" >/dev/null && ok "$a running" || info "$a not running (autostarts at login)"; done
pgrep -x gamemoded >/dev/null && ok "gamemoded available (Steam launch option: gamemoderun %command%)" || info "gamemoded idle (starts on demand)"
pgrep -f "hypr/scripts/gaming-dnd" >/dev/null && ok "gaming-dnd running (DND on the gaming workspace)" || bad "gaming-dnd not running (start: uwsm app -- ~/.config/hypr/scripts/gaming-dnd)"
[ -f /etc/pacman.d/hooks/hypr-update-guard.hook ] && ok "pacman update guard installed" || warn "pacman update guard not installed (see README: Safety net)"
if [ -d "$HOME/dotfiles/.git" ]; then
  last=$(git -C "$HOME/dotfiles" log -1 --format='%cr: %s' 2>/dev/null); ok "dotfiles repo, last save $last"
else warn "no ~/dotfiles repo"; fi
pgrep -f "hypr-session login" >/dev/null && ok "session autosave running" || bad "session autosave not running (start: uwsm app -- ~/.config/hypr/scripts/hypr-session login)"
[ -f "$HOME/.local/state/hypr-session/restore-next-login" ] && info "session restore at next login: ON (Super+Ctrl+S toggles)" || info "session restore at next login: off (Super+Ctrl+S toggles)"
[ "$(echo "$senv" | sed -n 's/^LANG=//p')" = "en_IN.UTF-8" ] && ok "LANG=en_IN.UTF-8 (btop needs a UTF-8 locale name)" || bad "LANG is not en_IN.UTF-8 (btop fails; re-login)"

echo "== GPU"
if command -v nvidia-smi >/dev/null; then
  nvidia-smi --query-gpu=name,driver_version,memory.used,memory.total,utilization.gpu --format=csv,noheader | \
    awk -F', ' '{printf "  \033[2m·\033[0m %s, driver %s, VRAM %s / %s, load %s\n",$1,$2,$3,$4,$5}'
  info "top VRAM users:"
  nvidia-smi --query-compute-apps=process_name,used_memory --format=csv,noheader 2>/dev/null | head -5 | sed 's/^/      /'
fi

echo
[ $fails = 0 ] && echo "${G}All checks passed.${N}" || echo "${R}$fails problem(s) found.${N}"
exit $fails
