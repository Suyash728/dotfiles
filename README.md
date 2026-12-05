# dotfiles: Hyprland + Noctalia on CachyOS

My desktop config, saved as a git history. The live files stay in their normal places in `$HOME`.
This repo holds **copies** (under `home/`), made by `dots-save`.

- Machine: CachyOS, RTX 5060 Ti (NVIDIA), MSI 2560x1440 @ 180 Hz on DP-1
- Desktop: **Hyprland 0.57 (Lua config, uwsm)** + **Noctalia 5.6** shell. KDE Plasma is installed but not used.
- Palette: R7rainz: bg `#141316`, fg `#e6e1e6`, pink `#eeb8cb`, purple `#cbbeff`, red `#ffb4ab`

## Everyday use

| Command | What it does |
|---|---|
| `dots-save "what I changed"` | Copy everything in `paths.txt` into `home/`, refresh the package lists, commit (and push, if a remote is set) |
| `dots-restore --dry-run` | Show what would be restored |
| `dots-restore ~/.config/hypr/config/user.lua` | Put one file or folder back from the repo (the current one is backed up to `~/dotfiles-restore-backup/`) |
| `dots-restore` | Put **everything** back (e.g. on a fresh install) |
| `cd ~/dotfiles && git log --stat` | History of changes |
| `git log -p -- home/.config/hypr/config/user.lua` | History of one file |
| `git checkout <commit> -- home/<path> && dots-restore <path>` | Go back to an older version of a file |

Automatic snapshot: before pacman upgrades Hyprland or Noctalia, a pacman hook runs `dots-save` (see *Update guard* below).
After a restore: run `hyprctl reload` and `noctalia msg config-reload`. Changes to `~/.config/uwsm/*` need a re-login.

## What is tracked (`paths.txt`)

**Not tracked, on purpose:** `fish_variables` and `*.bak` (they can hold API keys), clipboard and notification history,
wallpapers (110 MB+), and the backups in `~/hypr-setup/backup/`.

### Hyprland: `home/.config/hypr/`
| File | Controls |
|---|---|
| `hyprland.lua` | Entry point. Loads the CachyOS files below, then `user-binds.lua`, then `user.lua` **last** |
| `config/animations.lua` `decorations.lua` `colors.lua` `environment.lua` `inputs.lua` `misc.lua` `monitors.lua` `windowrules.lua` `workspaces.lua` `autostart.lua` | **CachyOS stock**: keep untouched, so updates can be merged (see *Updating CachyOS files*) |
| `config/variables.lua` | Stock, with edits: `MONITOR1 = "DP-1"`, `TERMINAL = "ghostty"` |
| `config/binds.lua` | CachyOS keybinds, **not loaded** (kept for reference) |
| `config/user-binds.lua` | **All my keybinds** |
| `config/user.lua` | **My rice and overrides**: monitor (180 Hz, VRR fullscreen-only, tearing off, auto-HDR off), input, look (blur, shadows, rounding, animations), window rules (yazi/cheat-sheet/swash floating), workspace 1 at login, autostart (Steam, Discord, Telegram, gaming-dnd, session autosave/restore) |
| `scripts/hypr-session` | Session restore: layout autosaved every minute; Super+Ctrl+S = restore it at the next login (on/off) |
| `scripts/gaming-dnd` | Do Not Disturb only on the `gaming` workspace, plus a "while you were gaming" summary |
| `scripts/rec-audio.sh` | Recording audio toggles (system / mic) |
| `scripts/toggle-rotation.sh` | Rotate the screen (F8 / Super+F12) |
| `scripts/cheatsheet.sh`, `cheatsheet.py` | Super+F1 keybind cheat sheet: renders `~/Desktop/Hyprland-Keybinds.md` in side-by-side columns that fit the window |
| `xdph.conf` | Screen-share portal (Hyprland) |

### Session environment: `home/.config/uwsm/`
| File | Controls |
|---|---|
| `env` | CachyOS stock session env |
| `env-hyprland` | **My env**: NVIDIA vars, cursor (macOS), `GTK_THEME=adw-gtk3-dark`, `XDG_MENU_PREFIX=arch-` (Open With menus), `XDG_CONFIG_DIRS` with kdedefaults, `QT_QPA_PLATFORMTHEME=kde`, `TERM`, `LANG=en_IN.UTF-8` |

### Noctalia shell
| File | Controls |
|---|---|
| `.config/noctalia/config.toml` | CachyOS stock |
| `.config/noctalia/user.toml` | **My overrides**: bar layout and widgets, stat pills, dock, idle (lock 10 min, screen off 15 min), night light, OSD, notifications, screenshots, recorder, control centre top-left, wallpapers (folder + 30-min rotation), theme templates |
| `.config/noctalia/palettes/R7rainz.json` | The colour palette. Everything (bar, Ghostty, btop, Qt/KDE apps, GTK apps, Firefox) is themed from this |
| `.local/state/noctalia/settings.toml` | Changes made in the Settings GUI (Super+Z) and the **enabled plugins list**. Overrides user.toml |
| `.local/share/noctalia/plugins/statbars/` | Bar plugin: CPU/RAM/swap and GPU/VRAM bar pills (hover = %, click = btop) |
| `.local/share/noctalia/plugins/wintitle/` | Bar plugin: Home button + app icon + window title (fades on focus change only) |

### Apps
| File | Controls |
|---|---|
| `.config/ghostty/config.ghostty` | Terminal: font, Noctalia theme, keys (Ctrl+Enter unbound) |
| `.config/yazi/` | yazi file manager (Super+E) + palette theme |
| `.config/zathura/zathurarc` | PDF reader + palette colours |
| `.config/glow/r7rainz.json` | glow Markdown colours (palette) |
| `.config/fastfetch/config.jsonc` | fastfetch layout (CachyOS logo, icons, memory/VRAM/disk bars) |
| `.config/starship.toml` | Shell prompt |
| `.config/fish/` | `config.fish`, `conf.d/` (starship, zoxide), `functions/` (`y` = yazi with cd on quit) |
| `.config/btop/btop.conf` | btop settings |
| `.config/hyprland-mimeapps.list` | Default apps in Hyprland: PDF/EPUB → Zathura, text/code → Kate, images → Gwenview, video/audio → Haruna, archives → Ark, .exe → Wine |
| `.config/xdg-desktop-portal/hyprland-portals.conf` | Portals: Hyprland for screen share and screenshots, KDE file picker |
| `.config/qt6ct/` | Unused (Qt uses KDE's theme now); kept in case |
| `.config/autostart/*.desktop` | Variety and KDE Connect: `NotShowIn=Hyprland` |
| `.config/mozilla/.../user.js` | Firefox: always ask where to save |
| `*/native-messaging-hosts/pywalfox.json` | Firefox Pywalfox → Noctalia colours |

### Docs and tools: `home/hypr-setup/`, `home/Desktop/`, `home/.local/bin/`
| File | What |
|---|---|
| `hypr-setup/README.md` | Full setup guide: logging in, file map, tweaks, updating, safety net |
| `hypr-setup/decisions.md` | Every decision and fix, with the reason |
| `hypr-setup/keybinds.md`, `Desktop/Hyprland-Keybinds.md` | Keybind tables (Super+F1 shows the Desktop one) |
| `hypr-setup/doctor.sh` | Health check (read-only) |
| `hypr-setup/restore.sh` | Undo the whole Hyprland setup |
| `hypr-setup/system/` | Files installed outside `$HOME` with sudo (the pacman update guard) |
| `.local/bin/dots-save`, `dots-restore` | These tools. `dots-save` pushes to GitHub (public: Suyash728/dotfiles) after each commit; the pacman-hook snapshot only commits (pushed on the next manual save) |
| `packages-repo.txt`, `packages-aur.txt` (repo root) | Explicitly installed packages, refreshed on each save |

## Update guard (pacman hook)

`hypr-setup/system/hypr-update-guard.hook` → `/etc/pacman.d/hooks/`, and `hypr-update-guard` → `/usr/local/bin/`.
Before pacman upgrades hyprland, noctalia, uwsm, the portal or the Hypr libraries, it:
1. prints old → new versions, flags minor/major jumps, and links the changelogs
2. runs `dots-save "snapshot before pacman update: …"`
3. on a big Hyprland/Noctalia jump, asks *Continue? [Y/n]* (auto-yes after 60 s, or when there's no terminal)

After the update: `~/hypr-setup/doctor.sh`. If something broke, `git log` here shows the snapshot to go back to.

## Updating CachyOS files

Reference clone: `~/src/cachyos-hypr-noctalia` (`git pull` there).
```
meld ~/src/cachyos-hypr-noctalia/etc/skel/.config/hypr ~/.config/hypr
meld ~/src/cachyos-hypr-noctalia/etc/skel/.config/noctalia ~/.config/noctalia
```
Take changes into the stock files only. Never into `user.lua`, `user-binds.lua`, `variables.lua`, `user.toml` or `palettes/`.
Never run the repo's `install.sh`, and never install the `cachyos-hypr-noctalia` package.

## Fresh install (rough order)

1. Install packages: `sudo pacman -S --needed - < packages-repo.txt`, then the AUR list with `paru -S --needed - < packages-aur.txt`.
2. `git clone <this repo> ~/dotfiles`, then copy the two tools into place:
   `install -Dm755 ~/dotfiles/home/.local/bin/dots-* -t ~/.local/bin/`
3. `dots-restore`. The Firefox profile folder name will differ: fix the `user.js` path.
4. Install the update guard (see `hypr-setup/README.md`), log in to **Hyprland (uwsm-managed)**,
   then run `noctalia msg plugins enable local/statbars`, `… local/wintitle` and `… noctalia/screen_recorder`.
5. `~/hypr-setup/doctor.sh`.
