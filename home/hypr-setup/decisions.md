# Decisions (given at Phase 0 → 1, 2026-12-04)

- Port whatever skel `/etc/profile.d/Hyprland.sh` sets into the uwsm env (Hyprland-only). Never install it system-wide.
- Install `nwg-look`, but never run it automatically (it writes GTK files that KDE shares).
- `org.freedesktop.secrets` → KWallet provides it. **Do NOT install gnome-keyring.** Report if pacman insists.
- If the cursor glitches on NVIDIA, use Hyprland `cursor:no_hardware_cursors`. Never touch `environment.d`.
- Skip gnome-calculator, gnome-text-editor and qview unless something depends on them (KDE apps are used instead).
- Top bar: clock **and date** centered (this differs from the KDE layout).

## Keybinds (Phase 6)
Base = the old Hyprland binds, with these changes:
- Super+V = clipboard (Noctalia) · Super+T = toggle float
- Super+Q = Ghostty, and Super+Enter = Ghostty (no kitty bind)
- Super+R and Super+Space = Noctalia launcher
- Super+W = Noctalia wallpaper picker · Super+N = Noctalia night light
- Alt+Space = KRunner, if it works on Hyprland
- Exit moved to **Super+Shift+M**
- Keep: Super+C close, Super+B browser, Super+E dolphin, Super+F fullscreen, Super+P pseudo, Super+\ togglesplit, Super+L lock,
  hjkl/arrows focus, +Shift move, +Ctrl resize, Super+1-0 / Shift move-to, Super+S scratchpad, Super+Alt+S move to scratchpad,
  Super+scroll, Print / Super+Shift+S screenshots, F12 and Super+F12 rotation toggle, media/brightness keys.

## Added at Phase 1 → 2
- Hide the plain "Hyprland" SDDM entry only if it can be done without touching SDDM config. Otherwise the README tells you to always pick "Hyprland (uwsm-managed)".
- Phase 5: really test Noctalia's polkit agent with `pkexec true` from a terminal. If no dialog appears, install hyprpolkitagent and autostart it via uwsm.

## Changes after the keybinds were applied
- Rotation toggle: **F8** and Super+F12. Plain F12 is left free for Steam, browsers and games.
- Browser: Super+B = **Firefox**. No shortcut for Chromium.
- Hyprland-only dark theme: Noctalia "qt" template ON (qt6ct colours), portal Settings = gtk, qt6ct icons = candy-icons.

## Phase 3 decisions
- Palette: R7rainz **README** colours (#141316 / #e6e1e6 / pink #eeb8cb / purple #cbbeff / red #ffb4ab). The 11 other roles are derived.
- GTK in Hyprland: `GTK_THEME=adw-gtk3-dark` (uwsm env only). Shared gtk-3.0/gtk-4.0 untouched; Noctalia GTK templates off.
- Variety: not in Hyprland (`NotShowIn=Hyprland;` in its autostart file). Static wallpaper = Noctalia default (owl).
- Templates: qt, ghostty, pywalfox (Firefox, also affects Firefox in KDE). Kitty → **uninstall** (was pre-installed; reinstall with `sudo pacman -S kitty` if needed). btop: pending (asked what it is).
- Extras: starship prompt + fastfetch from R7rainz (shared with KDE's Konsole). Others skipped.

## Phase 4 decisions
- Bar: launcher, window title, workspaces | clock + date only (centred) | [CPU RAM swap bars] [GPU VRAM bars] [↓↑ net] weather tray clipboard BT network recorder night-light volume notifications.
- Stat pills = local plugin `~/.local/share/noctalia/plugins/statbars` (horizontal ui.progress bars, hover = %, click = btop).
- Dock: 21 KDE launchers in KDE order, floating, always visible, reserve space.
- Idle: lock 10 min, display off 15 min, no suspend. OSD bottom-centre, notifications top-right. Night light automatic sunset→sunrise (Navi Mumbai), 4000K; bar moon button: click = schedule on/off, right-click = force.
- Dock icons: some show generic placeholders (Noctalia doesn't pick up candy-icons). The user said to skip this.

## Phase 4 fixes (user requests)
- Brightness: DDC/CI on (`[brightness] enable_ddcutil = true`), MSI on i2c-2. Monitor tab slider works.
- Monitor tab can't host night-light controls (built-in), so a night-light button sits in the bar.
- Screenshots: copy to clipboard + save to ~/Pictures/Screenshots + swash (opens 1400x900). Alt+Print = window.
- Recording: official `noctalia/screen_recorder` plugin + gpu-screen-recorder. Super+Shift+R region, Super+Ctrl+R monitor,
  Super+Alt+R portal (window). Super+Alt+A / Super+Alt+M toggle system audio / mic (scripts/rec-audio.sh). ~/Videos/Recordings.
- Window title: local plugin `local/wintitle` (fade/slide 220 ms on change, driven by Hyprland events) replaces the built-in active_window widget.
- Net speed pill moved to the start of the right section.
- Global keys: Super+Alt+Up/Down = volume ±5%, Super+Alt+Right/Left = brightness ±10% (DDC).
- Startup workspace: 1 (user.lua overrides CachyOS's name:gaming default; focus 1 on hyprland.start).
- Session restore (option C): scripts/hypr-session. Super+Ctrl+S saves "next" -> restored once at next login,
  then archived as last-restored.json. Super+Ctrl+Shift+S cancels. Named layouts: `hypr-session save NAME` /
  `restore NAME`. Games/dialogs skipped; single-instance apps launched once, terminals/Dolphin per window.
- Gaming freeze fix (2026-12-04): switching to the `gaming` workspace sometimes froze. The log showed 24k
  "atomic commit failed: ALLOW_MODESET PAGE_FLIP_ASYNC Invalid argument" errors: the VRR on/off modeset was sent
  as a tearing flip, which NVIDIA rejects. Tearing is OFF (allow_tearing=false, `immediate` rule commented out).
  VRR stays on (vrr=2). Backup: backup/user.lua.before-tearing-fix.

## Phase 5
- Secret Service = **gnome-keyring** (pre-installed 2026-10-07 as a qtkeychain-qt6 dependency, NOT by us). The login manager's PAM
  unlocks it, and it already owns org.freedesktop.secrets in KDE too. Kept as is, so both sessions share one keyring. KWallet still runs for KDE apps.
  Noctalia's clipboard key lives there ("Noctalia encrypted storage key"); history already survives reboots.
- Polkit: Noctalia's built-in agent works (`pkexec true` exit 0). No hyprpolkitagent.
- File picker: kept as is (user). XDG_MENU_PREFIX=arch- in env-hyprland (uwsm defaulted to "hyprland-", which has no menu file) + kbuildsycoca6.
- Autostart (user.lua hyprland.start): kdeconnect-indicator, steam -silent, discord --start-minimized, Telegram -startintray.
- KDE Connect: keep; open ufw 1714-1764 tcp+udp (user runs sudo).
- File manager to try: yazi (terminal) next to Dolphin.
- yazi installed (+ zoxide, imagemagick, resvg). Super+Shift+E = floating Ghostty yazi (class dev.yazi.files, 1500x900).
  Theme = R7rainz palette (~/.config/yazi). Fish: `y` (cd on quit) and `z` (zoxide); these are shared with Konsole, which is harmless.
- ufw: 1714:1764 tcp/udp opened for KDE Connect (user ran sudo).
- KDE Connect: user doesn't want it in Hyprland. ~/.config/autostart/org.kde.kdeconnect.daemon.desktop = copy of the system file
  + NotShowIn=Hyprland (KDE unchanged); indicator autostart removed. ufw ports: user may close them again.
- Fullscreen animation: tried a smooth no-overshoot windowsMove curve; user reverted it (the browser content snap remains anyway). Back to r7whip.
- Window title: animates ONLY on focus change (new window address); same-window title changes (terminal tasks, tabs) swap instantly.

## Phase 6/7/8
- Phase 6: keybind table printed, saved in keybinds.md. 107 binds, no duplicates. Gaming workspace has no key (Super+G free, offered).
- Phase 7 (VRAM/180 Hz comparison vs KDE): **skipped by user** ("staying on Hyprland"). doctor.sh still checks 180 Hz and prints VRAM.
- **Shared-GTK leak found and fixed (Phase 8 audit):** KDE apps in Hyprland D-Bus-start kded6, whose gtkconfig module
  re-syncs ~/.config/gtk-3.0 + gtk-4.0. Without Plasma's XDG_CONFIG_DIRS (~/.config/kdedefaults) it wrote icon theme
  "breeze" (KDE uses candy-icons from its Look-and-Feel defaults) and button SVGs with the qt6ct fallback font.
  Fix: env-hyprland exports XDG_CONFIG_DIRS=$HOME/.config/kdedefaults:/etc/xdg (as Plasma does) + qt6ct fonts =
  KDE defaults (Noto Sans 10 / Hack 10). gtk-3.0/gtk-4.0 restored from the pre-setup backup; verified that a fresh
  kded6 run in Hyprland leaves them byte-identical. Overwritten copies kept in backup/gtk-overwritten-by-kded-2300.
  doctor.sh checks this.
- HDR: render.cm_auto_hdr = 0 (user: F11/fullscreen kept switching the monitor to HDR). Monitor stays SDR always.
- 2026-12-05: Super+E = yazi, Super+Shift+E = Dolphin (swapped). Bar left-most = Home button (control-center widget,
  glyph "home") instead of the launcher (still Super+R / Super+Space). Wallpaper picker folder = ~/Pictures/Wallpapers
  (symlinks to Variety's Unsplash/Earth View downloads + Noctalia owl); before, it was empty = ~/Pictures = screenshots.
  Desktop copy of all shortcuts: ~/Desktop/Hyprland-Keybinds.md.
- 2026-12-05: Home button moved INTO the wintitle plugin (glyph "home", translateY -1, click = panel-toggle control-center),
  because the separate control-center widget sat ~1px low next to the title. Title label uses baseline = "inkCentered".
  Measured: home 8–22, app icon 7–24, text 10–21 (bar 32px).
- 2026-12-05: Ghostty ctrl+enter (default toggle_fullscreen) unbound in config.ghostty.
- 2026-12-05: Document defaults (Hyprland only, ~/.config/hyprland-mimeapps.list): PDF/EPUB/ebooks -> Zathura
  (zathura + zathura-pdf-mupdf, themed in ~/.config/zathura/zathurarc); .txt/.md/logs -> Kate (user kept Kate).
  KDE keeps ~/.config/mimeapps.list (Okular for PDF). Before, .txt opened in LibreOffice Writer in Hyprland.
- 2026-12-05: Qt platform theme in Hyprland = **kde** (env-hyprland), not qt6ct. Under qt6ct, KDE apps (Dolphin, Kate, ...)
  got a white background with pale text. With "kde", Qt apps look exactly like in KDE (Gently dark, Breeze, candy-icons).
  The qt6ct config (and the Noctalia "qt" template) stays on disk but is unused; to go back, delete the export at the end of env-hyprland.
- 2026-12-05: Firefox always asks where to save (useDownloadDir=false, pinned in profile user.js). Tested: KDE save dialog appears in Hyprland.
- 2026-12-05: Control centre opens attached at the bar's top-left (control_center_position = top_left), under the Home button (also for Super+X).
- 2026-12-05: Caffeine button (built-in 'caffeine' widget) added right after night light. On = idle inhibitor: no lock, no screen-off, until toggled off.
- 2026-12-05: Alt+Space = Noctalia launcher (KRunner bind removed; KRunner still runs from the launcher).
- 2026-12-05: Global media keys: Super+Alt+Space play/pause, Super+Alt+. next, Super+Alt+, previous (locked binds, via Noctalia).

## 2026-12-05: Hyprland is now the only DE
- **KDE theming now allowed** (user: "hyprland is now my only main DE"). The Noctalia templates `kcolorscheme`, `gtk3` and `gtk4` are ON:
  kdeglobals ColorScheme=noctalia (palette), gtk-3.0/4.0 import noctalia.css. Backup: backup/kde-before-noctalia-theme/.
  The old rule "templates must not write KDE/shared GTK files" no longer applies. KDE packages are still kept (Dolphin, Kate, portal, Qt theme).
- Super+G = gaming workspace. Super+F1 = cheat sheet (glow in floating Ghostty, class dev.cheatsheet).
- gaming-dnd (scripts/gaming-dnd, autostart): DND only on the `gaming` workspace, plus a summary toast with counts per app when leaving.
  Tested: DND on/off and 2 test notifications counted.
- Wallpapers: 12 purple/violet abstract wallpapers from wallhaven.cc (SFW, 4K+) in ~/Pictures/Wallpapers/Purple Abstract.
  Rotation every 30 min, random, recursive, paused while fullscreen.
- Recording audio verified: mic only and both (system+mic) each produced an audio track (system was verified earlier).
- Dotfiles: ~/dotfiles git repo (copy-based; paths.txt; dots-save / dots-restore in ~/.local/bin; package lists). No secrets
  (fish_variables/*.bak excluded). Update guard pacman hook staged in hypr-setup/system/ (user installs with sudo).
- 2026-12-05: Cheat sheet fixed (renders after resize, opens at top, glow style ~/.config/glow/r7rainz.json). Dotfiles pushed to GitHub (private Suyash728/dotfiles); dots-save auto-pushes.
- 2026-12-05: dotfiles repo made PUBLIC (user's choice). Commit email rewritten to suyashkerkar642005@gmail.com (repo-local git config); location Navi Mumbai kept.
- 2026-12-05: **Session restore reworked** (user: "didn't retain a single window"). Cause: no snapshot was ever written before logout
  (the folder was unchanged), so restore had nothing to load. Now `hypr-session login` (autostart) autosaves auto.json every 60 s
  (atomic write; never overwritten by an empty desktop) and restores it at login if armed. Super+Ctrl+S = arm/disarm (flag file
  restore-next-login). Tested: save → close → restore (KCalc + Dolphin, exact geometry) and the armed-login path.
- 2026-12-05: btop "No UTF-8 locale detected!": LANG=en_IN has no ".UTF-8" in its name. env-hyprland exports LANG=en_IN.UTF-8.
- 2026-12-05: Super+F1 cheat sheet rewritten: added launcher modes (/calc /emo /win /wall /pan /session), Ghostty tabs/splits, Dolphin; removed obvious keys (arrows/Enter/q, hardware media/volume keys, j/k). hypr-setup/keybinds.md is now an exact copy.
- 2026-12-05: Cheat sheet trimmed to the user's picks (no Apps / launcher / workspace-switch / volume-media rows) and rendered by
  scripts/cheatsheet.py in columns (picks the fewest columns that fit the window height; window 2440x1150). Glow no longer used for it.
- 2026-12-05: btop still failed from Ctrl+Shift+Esc / stat pills: Ghostty is one shared process started before the LANG fix, so new
  windows keep LANG=en_IN. Launchers now run `btop --force-utf` (works regardless of locale), in a floating 1400x900 window (class dev.btop).
- 2026-12-06: Gaming-workspace "border" was inside the game: larp started windowed (LARP_DISPLAY_MODE unset) and draws ~20px margins although Hyprland had it fullscreen at 2560x1440. play-larp-v1.1.3.sh now exports LARP_DISPLAY_MODE=borderless (backup in backup/). Other games: set Fullscreen/Borderless in game, or gamescope.
- 2026-12-06: hyprland-mimeapps.list now names every common default explicitly (was inheriting KDE's list): images → Gwenview, video+audio → Haruna (flac/ogg used to open in Firefox, wav/opus in mpv), archives → Ark (rar had none), code/config text (json, sh, py, yaml, …) → Kate (were Firefox/vim/micro), .exe/.msi → Wine. Not set: ISO images, .ics (no calendar app). Backup: backup/hyprland-mimeapps.list.before-full.
- 2026-12-06: Wallpapers: removed the Unsplash/Earth View links to Variety and moved Variety's downloaded images (546 files, 586 MB) to the Trash; the 12 purple abstract images moved from Purple Abstract/ into ~/Pictures/Wallpapers itself. Rotation (30 min, random) now uses only these + the owl. Variety still autostarts in KDE only and will download again there.
