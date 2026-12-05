# Hyprland + Noctalia on CachyOS (next to KDE Plasma)

Built 2026-12-04 by following `~/Desktop/Hyprland-Noctalia-Playbook.md`.
Hyprland is the main session; KDE Plasma is untouched and still works.

| | Version at setup |
|---|---|
| Hyprland | 0.57.2 (Lua config) |
| Noctalia shell | 5.6.0 |
| uwsm | 0.27.2 |
| xdg-desktop-portal-hyprland | 1.5.0 |
| Plasma | 6.8.3 |
| Kernel / GPU | 7.3.7-cachyos, RTX 5060 Ti, NVIDIA 620.85.02 |

Quick check at any time: `~/hypr-setup/doctor.sh` (read-only; checks everything below).

---

## Logging in / switching to KDE

- At the login screen (Plasma Login Manager), always pick **"Hyprland (uwsm-managed)"**.
  The plain **"Hyprland"** entry skips uwsm, so the env files, autostart and portals in this setup won't load.
- **Switch to KDE:** log out (Super+Alt+C → Log out, or Super+Shift+M), then pick **"Plasma (Wayland)"**.
  Both sessions share your home folder, but every Hyprland-only setting lives in files KDE never reads.
- You land on **workspace 1**. Games open on the **`gaming`** workspace automatically (CachyOS rule).

## What's installed

From `installed-packages.txt`: hyprland, uwsm, xdg-desktop-portal-hyprland, noctalia, ghostty,
adw-gtk-theme, qt6ct, archlinux-xdg-menu, brightnessctl, grim, slurp, swash, hyprpicker, playerctl,
nwg-look (installed, never run automatically), ttf-jetbrains-mono-nerd, xorg-xhost, apple_cursor, starship,
gpu-screen-recorder, yazi, zoxide, imagemagick, resvg.
Removed: kitty (was pre-installed; `sudo pacman -S kitty` to get it back).

**Not installed on purpose:** the `cachyos-hypr-noctalia` package (its files were copied by hand instead),
gnome-calculator, gnome-text-editor, qview, hyprpolkitagent (Noctalia's own polkit agent works), Variety in Hyprland.

## File map (what controls what)

| File | Controls |
|---|---|
| `~/.config/hypr/hyprland.lua` | Entry point: loads the CachyOS files, then `user-binds.lua`, then `user.lua` last |
| `~/.config/hypr/config/*.lua` (animations, decorations, windowrules, workspaces, misc, …) | **CachyOS stock** (only `variables.lua` edited: MONITOR1=DP-1, TERMINAL=ghostty). Don't customise here |
| `~/.config/hypr/config/user.lua` | **Your rice**: monitor (2560x1440@180, VRR fullscreen-only, no tearing), input, R7rainz look (blur, shadows, animations), window rules, start on workspace 1, autostart (Steam/Discord/Telegram), session auto-restore |
| `~/.config/hypr/config/user-binds.lua` | **All keybinds** (replaces CachyOS `binds.lua`, which stays on disk for reference) |
| `~/.config/hypr/scripts/hypr-session` | Session save/restore (Super+Ctrl+S) |
| `~/.config/hypr/scripts/rec-audio.sh` | Recording audio toggles (system / mic) |
| `~/.config/hypr/scripts/toggle-rotation.sh` | Landscape ↔ portrait (F8 / Super+F12) |
| `~/.config/uwsm/env` | CachyOS stock session env |
| `~/.config/uwsm/env-hyprland` | **Hyprland-only env**: NVIDIA vars, cursor, `GTK_THEME=adw-gtk3-dark`, `XDG_MENU_PREFIX=arch-`, `XDG_CONFIG_DIRS` with kdedefaults, `QT_QPA_PLATFORMTHEME=kde` |
| `~/.config/noctalia/config.toml` | Noctalia CachyOS stock |
| `~/.config/noctalia/user.toml` | **Your Noctalia overrides**: bar layout, widgets, dock, idle, night light, OSD, screenshots, templates, plugins |
| `~/.config/noctalia/palettes/R7rainz.json` | Colour palette (pink #eeb8cb, purple #cbbeff, bg #141316) |
| `~/.local/state/noctalia/settings.toml` | Changes made in the Noctalia Settings GUI (Super+Z); **overrides user.toml**. Also holds the enabled-plugins list |
| `~/.local/share/noctalia/plugins/statbars/` | Bar plugin: CPU/RAM/swap and GPU/VRAM bar pills |
| `~/.local/share/noctalia/plugins/wintitle/` | Bar plugin: Home button + animated window title (animates on focus change only) |
| `~/.config/xdg-desktop-portal/hyprland-portals.conf` | Portals in Hyprland: hyprland (screenshare/screenshot), KDE file picker, gtk settings |
| `~/.config/qt6ct/` | Unused since 2026-12-05 (Qt apps use KDE's theme: `QT_QPA_PLATFORMTHEME=kde`). Kept, with KDE fonts, in case you switch back |
| `~/.config/ghostty/` | Terminal (Noctalia theme) |
| `~/.config/yazi/` | yazi file manager + R7rainz theme |
| `~/.config/starship.toml`, `~/.config/fastfetch/`, `~/.config/fish/conf.d/{starship,zoxide}.fish`, `~/.config/fish/functions/y.fish` | Shell extras (also active in Konsole) |
| `~/.config/autostart/variety.desktop`, `org.kde.kdeconnect.daemon.desktop` | Copies with `NotShowIn=Hyprland` (KDE still starts them) |

## Where to put your own tweaks

- **Hyprland:** `~/.config/hypr/config/user.lua` (look, rules, autostart) and `user-binds.lua` (keys).
  After editing: `Hyprland --verify-config -c ~/.config/hypr/hyprland.lua && hyprctl reload`, then `hyprctl configerrors`.
- **Colours:** `~/.config/noctalia/palettes/R7rainz.json` (Noctalia re-themes Ghostty, Qt apps, btop, Firefox).
- **Bar, dock and shell:** Noctalia Settings (**Super+Z**) for quick changes, or `~/.config/noctalia/user.toml`.
  Check with `noctalia config validate`; apply with `noctalia msg config-reload`.
  GUI changes land in `~/.local/state/noctalia/settings.toml` and win over user.toml.
- **Session env (Hyprland only):** `~/.config/uwsm/env-hyprland`. Re-login to apply.
- **Never** put env vars in `/etc/environment`, `~/.config/environment.d/` or `~/.config/plasma-workspace/env/` (KDE reads those).
- **Don't restart Noctalia with `pkill -x noctalia`**. That also kills Firefox's Pywalfox host. Use
  `kill $(pgrep -xo noctalia); uwsm app -- noctalia`, or simply re-login.

## Keybinds

Full table: [`keybinds.md`](keybinds.md). The essentials:

| Keys | Action | Keys | Action |
|---|---|---|---|
| Super+Q / Enter | Ghostty | Super+C | Close window |
| Super+B | Firefox | Super+F / Super+D | Fullscreen / maximise |
| Super+E / Shift+E | yazi / Dolphin | Super+T | Toggle floating |
| Super+R / Space, Alt+Space | Launcher | Super+1–0 (+Shift) | Workspace (move window) |
| Super+V | Clipboard | Super+Arrows (+Shift/+Ctrl) | Focus (move/resize) |
| Super+X / A | Control centre / notifications | Super+S / Alt+S | Scratchpad / send to it |
| Super+Z | Noctalia settings | Super+Tab, Alt+Tab | Window switcher / cycle |
| Super+L | Lock | Super+Alt+C | Power menu |
| Print / Super+Shift+S | Region screenshot | Super+Print / Alt+Print | Full screen / window |
| Super+Shift+R / Ctrl+R / Alt+R | Record region / monitor / picker | Super+Alt+A / M | Recording: system audio / mic |
| Super+Alt+↑↓ | Volume ±5 | Super+Alt+→← | Brightness ±10 (DDC) |
| Super+Alt+Space | Play / pause | Super+Alt+. / , | Next / previous track |
| Super+N | Night light force | F8 / Super+F12 | Rotate screen |
| Super+Ctrl+S | Session restore at next login on/off | Super+Ctrl+Shift+S | Force it off |
| Super+Shift+M | Exit Hyprland | Super+Escape | Click to kill a window |

## Features worth knowing

- **Session restore:** your window layout is autosaved every minute (`~/.local/state/hypr-session/auto.json`; an empty
  desktop never overwrites it). **Super+Ctrl+S** turns "restore at next login" on or off, with a notification. At the next login
  the latest layout comes back once, then it switches itself off. Floating windows return at their exact size and position.
  `hypr-session status` shows the state. Named layouts: `hypr-session save work` / `restore work` / `list`.
  Games and dialogs are skipped. Browsers restore their own tabs. Terminals reopen in the same folder. Log: `restore.log`.
- **Screenshots:** copied to the clipboard, saved in `~/Pictures/Screenshots`, and opened in swash to annotate.
- **Recordings:** `~/Videos/Recordings` (gpu-screen-recorder, h264, 60 fps). Press the same key again to stop.
- **Night light:** automatic sunset → sunrise (Navi Mumbai), 4000 K. Bar moon button: click = schedule, right-click = force.
- **Idle:** lock at 10 min, screen off at 15 min, never suspend.
- **Clipboard history** survives reboots. It is encrypted with a key in the login keyring (gnome-keyring, unlocked at login, shared with KDE).
- **Gaming:** games land on `gaming` (Super+G) in fullscreen with VRR. Tearing is **off**: it froze the screen on NVIDIA when switching to
  the gaming workspace. For GameMode, add `gamemoderun %command%` to a game's Steam launch options.
- **Gaming DND:** on the `gaming` workspace, notification popups are held (`scripts/gaming-dnd`). They still go to the bell.
  When you leave, a "While you were gaming: N notifications (Discord, …)" toast appears. Fullscreen video elsewhere is not affected.
  A DND you turned on yourself is left alone. Log: `~/.local/state/hypr-session/gaming-dnd.log`.
- **Wallpapers:** Super+W picker on `~/Pictures/Wallpapers` (12 purple/violet abstract wallhaven images + the Noctalia owl; Variety images removed 2026-12-06). Rotates randomly every
  30 min, paused while something is fullscreen. Drop new images into that folder.
- **Theme everywhere:** the R7rainz palette drives the bar, Ghostty, btop, Firefox (Pywalfox), **KDE/Qt apps** (Noctalia writes the
  `noctalia` KDE colour scheme into `kdeglobals`) and **GTK apps** (`gtk-3.0/4.0/noctalia.css`). Change the palette and everything follows.
- **Cheat sheet:** Super+F1 shows `~/Desktop/Hyprland-Keybinds.md`.
- **Files:** yazi (Super+E) or Dolphin (Super+Shift+E). In a terminal, `y` opens yazi and keeps the folder on quit, and `z name` jumps to a folder.

## Updating

- **Hyprland and Noctalia updates can rename or remove config options.** Before a big update
  (`hyprland` or `noctalia` minor/major version), read their changelogs:
  Hyprland: https://github.com/hyprwm/Hyprland/releases · Noctalia: https://github.com/noctalia-dev/noctalia/releases
  After updating: run `~/hypr-setup/doctor.sh`, `hyprctl configerrors` and `noctalia config validate`.
  Noctalia 5.6 has already removed the `scripted` widget type once, which is why the bar pills are plugins.
- **Merging CachyOS config updates** (`cachyos-hypr-noctalia`). The reference clone is `~/src/cachyos-hypr-noctalia`:
  ```
  cd ~/src/cachyos-hypr-noctalia && git pull
  sudo pacman -S meld     # once
  meld ~/src/cachyos-hypr-noctalia/etc/skel/.config/hypr ~/.config/hypr
  meld ~/src/cachyos-hypr-noctalia/etc/skel/.config/noctalia ~/.config/noctalia
  ```
  Take their changes into the **stock** files (everything except `user.lua`, `user-binds.lua`, `variables.lua`, `user.toml`, `palettes/`).
  Your rice lives only in those override files, so it survives. Never run the repo's `install.sh`, and never install the
  `cachyos-hypr-noctalia` package (it conflicts with `cachyos-kde-settings`).

## Safety net

- **Dotfiles repo `~/dotfiles`** (git, see its README). `dots-save "message"` snapshots all config; `dots-restore <path>` puts a file back.
  It also snapshots automatically before Hyprland/Noctalia updates.
- **Update guard** (pacman hook). Install once:
  ```
  sudo install -Dm644 ~/hypr-setup/system/hypr-update-guard.hook /etc/pacman.d/hooks/hypr-update-guard.hook
  sudo install -Dm755 ~/hypr-setup/system/hypr-update-guard /usr/local/bin/hypr-update-guard
  ```
  Before upgrading hyprland/noctalia/uwsm/portal/hypr libs it shows old → new versions + changelog links, runs `dots-save`,
  and asks before a big Hyprland/Noctalia jump. Remove: `sudo rm /etc/pacman.d/hooks/hypr-update-guard.hook /usr/local/bin/hypr-update-guard`.

- `~/hypr-setup/doctor.sh`: health check. Covers config parsing, Noctalia and its plugins, portals, polkit, keyring, menus,
  shared-GTK guard, 180 Hz, VRAM.
- `~/hypr-setup/restore.sh [--dry-run]`: removes this setup from your home folder, puts the backups back, and lists the
  packages to remove. Run it from KDE. It never touches KDE config.
- `~/hypr-setup/backup/`: the full pre-setup backup (`LATEST`) plus per-change copies.
- `~/hypr-setup/decisions.md`: every decision and fix, with the reason. `added-files.txt` / `installed-packages.txt`: what restore.sh removes or lists.
- System snapshot from before the setup (root only): `sudo snapper -c root list | grep pre-hyprland`.

## KDE status

Hyprland is the only desktop in use since 2026-12-05. KDE Plasma stays installed for a few weeks, but KDE colours now follow the
Noctalia palette (`kdeglobals`). When removing KDE, remove **only the Plasma session**: Dolphin, Kate, Okular, the KDE file picker,
`plasma-integration` (Qt theme) and `kdedefaults` are still used by this setup.

## Differences from the old KDE layout

- Clock **and date** centred in the top bar. Window title + workspaces are on the left; stat pills, network speed and tray are on the right.
- Window title animates on focus change only.
- Tearing off in games (VRR still on).
- KDE Connect not started in Hyprland (your choice).
- Secret Service = gnome-keyring (same as in KDE), not KWallet.
- Qt/KDE apps use the pink/purple Noctalia colour scheme instead of Gently.
- Dock icons: some show generic placeholders (skipped by choice).
