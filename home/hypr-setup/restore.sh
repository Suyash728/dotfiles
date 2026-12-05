#!/usr/bin/env bash
# Undo the Hyprland + Noctalia playbook. Never touches KDE/Plasma config.
# Usage: restore.sh [--dry-run] [--yes] [backup-timestamp]   (default: backup/LATEST)
# Best run from a KDE session (or a TTY), not from inside Hyprland.
set -u
DIR="$HOME/hypr-setup"
DRY=0; YES=0; TS=""
for a in "$@"; do
  case "$a" in
    --dry-run|-n) DRY=1 ;;
    --yes|-y)     YES=1 ;;
    *)            TS="$a" ;;
  esac
done
TS="${TS:-$(cat "$DIR/backup/LATEST")}"
B="$DIR/backup/$TS"
[ -d "$B" ] || { echo "Backup $B not found"; exit 1; }

run() { if [ $DRY = 1 ]; then echo "  [dry-run] $*"; else "$@"; fi; }

echo "Restoring from $B"
[ $DRY = 1 ] && echo "(dry run: nothing will change)"
if [ $DRY = 0 ] && [ $YES = 0 ]; then
  [ -n "${HYPRLAND_INSTANCE_SIGNATURE:-}" ] && echo "WARNING: you are inside Hyprland. Better run this from KDE."
  read -r -p "This removes the Hyprland/Noctalia setup from your home folder. Continue? [y/N] " ans
  [ "$ans" = y ] || [ "$ans" = Y ] || { echo "Aborted."; exit 0; }
fi

# Paths under ~/.config that the playbook added or changed.
# Present in backup -> put the backup back. Absent in backup -> the playbook created it -> remove.
MANAGED=(hypr noctalia uwsm ghostty kitty gtk-3.0 gtk-4.0 qt5ct qt6ct xdg-desktop-portal environment.d fish starship.toml fastfetch)

for n in "${MANAGED[@]}"; do
  t="$HOME/.config/$n"
  if [ -e "$B/$n" ]; then
    run rm -rf "$t"; run cp -a "$B/$n" "$t"; echo "restored  ~/.config/$n"
  elif [ -e "$t" ]; then
    run rm -rf "$t"; echo "removed   ~/.config/$n (added by playbook)"
  fi
done

# Individual files edited in place (autostart/variety.desktop got NotShowIn=Hyprland)
if [ -d "$B/autostart" ]; then
  for f in "$B"/autostart/*; do
    run cp -a "$f" "$HOME/.config/autostart/"; echo "restored  ~/.config/autostart/$(basename "$f")"
  done
fi

# Extra files added in later phases (one path per line, relative to $HOME). This also removes
# Noctalia's state (~/.local/state/noctalia: plugin list, clipboard history, notifications).
if [ -f "$DIR/added-files.txt" ]; then
  while IFS= read -r f; do
    [ -n "$f" ] && [ -e "$HOME/$f" ] && { run rm -rf "$HOME/$f"; echo "removed   ~/$f"; }
  done < "$DIR/added-files.txt"
fi

# Rebuild KDE's app cache (Hyprland used XDG_MENU_PREFIX=arch-; KDE uses its own)
command -v kbuildsycoca6 >/dev/null && run kbuildsycoca6 >/dev/null 2>&1 && echo "rebuilt   KDE app cache (kbuildsycoca6)"

echo
echo "Other backups kept in $DIR/backup (per-phase copies of user.lua, user.toml, env-hyprland, plugin)."
echo "  Noctalia GUI settings before Phase 3: $DIR/backup/settings.toml.before-phase3"
echo
echo "Packages installed by the playbook (remove by hand if you want):"
[ -f "$DIR/installed-packages.txt" ] && sed 's/^/  /' "$DIR/installed-packages.txt" || echo "  (none recorded)"
echo "  e.g.  sudo pacman -Rns \$(cat $DIR/installed-packages.txt)"
echo "  (check the list first: ghostty/yazi/starship are also usable from KDE)"
echo "  kitty was removed in Phase 3 (it was pre-installed). Reinstall: sudo pacman -S kitty"
echo
echo "System changes made outside your home folder (undo by hand if wanted):"
echo "  ufw ports for KDE Connect: sudo ufw delete allow 1714:1764/udp && sudo ufw delete allow 1714:1764/tcp"
echo "  System snapshot (root only, not /home): sudo snapper -c root list | grep pre-hyprland"
echo
echo "KDE/Plasma config was never changed, so there is nothing to restore there."
