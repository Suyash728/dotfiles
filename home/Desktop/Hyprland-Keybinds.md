# Hyprland Keybinds & Shortcuts

`Super` = Windows key. The binds live in `~/.config/hypr/config/user-binds.lua`. Health check: `~/hypr-setup/doctor.sh`.

## Apps
| Keys | Action |
|---|---|
| Super+Q / Super+Enter | Ghostty terminal |
| Super+B | Firefox |
| Super+E | yazi file manager (floating) |
| Super+Shift+E | Dolphin |
| Ctrl+Shift+Esc | btop (system monitor) |

## Noctalia shell
| Keys | Action |
|---|---|
| Super+R / Super+Space / Alt+Space | App launcher |
| Super+. | Emoji picker |
| Super+V | Clipboard history |
| Super+W | Wallpaper picker (~/Pictures/Wallpapers) |
| Super+N | Night light on/off (forced) |
| Super+L | Lock screen |
| Super+Z | Noctalia settings |
| Super+X | Control centre |
| Super+A | Notifications |
| Super+Alt+C | Power menu (log out / reboot / shut down) |
| Super+Tab | Window switcher |
| Super+F1 | This keybind cheat sheet (q to close) |
| Alt+Tab | Cycle windows |

## Screenshots & recording
| Keys | Action |
|---|---|
| Print / Super+Shift+S | Region screenshot → clipboard + ~/Pictures/Screenshots + annotate |
| Super+Print | Full-screen screenshot |
| Alt+Print | Screenshot of the focused window |
| Super+Shift+R | Record a region (press again to stop) |
| Super+Ctrl+R | Record the whole monitor |
| Super+Alt+R | Record via picker (window or screen) |
| Super+Alt+A | Recording: toggle system audio |
| Super+Alt+M | Recording: toggle microphone |
| Super+Shift+P | Colour picker (copies hex) |

## Windows
| Keys | Action |
|---|---|
| Super+C | Close window |
| Super+Escape | Click a window to force-kill it |
| Super+F | Fullscreen |
| Super+D | Maximise (keeps bar and gaps) |
| Super+T | Toggle floating |
| Super+P | Pseudo-tile |
| Super+\ | Toggle split direction |
| Super+Arrows / H J K | Move focus (Super+L is lock, so use Super+→ for right) |
| Super+Shift+Arrows / H J K L | Move window |
| Super+Ctrl+Arrows / H J K L | Resize window (hold to repeat) |
| Super + left-drag | Move window with the mouse |
| Super + right-drag | Resize window with the mouse |
| Super+- / Super+= | Zoom out / in |
| Super+Shift+M | Exit Hyprland (log out) |

## Workspaces
| Keys | Action |
|---|---|
| Super+1 … Super+0 | Go to workspace 1–10 |
| Super+Shift+1 … 0 | Move window to workspace 1–10 |
| Super+Scroll | Next / previous workspace |
| Super+G | Go to the `gaming` workspace (notifications held while there) |
| Super+S | Show/hide scratchpad |
| Super+Alt+S | Send window to scratchpad |
| *(games)* | Open on the `gaming` workspace automatically (Super+G) |

## Hardware & system
| Keys | Action |
|---|---|
| Volume keys / Mute / Mic mute | Volume with on-screen popup |
| Play-Pause / Next / Previous | Media control |
| Brightness keys | Monitor brightness |
| Super+Alt+↑ / ↓ | Volume ±5% (works in games and on the lock screen) |
| Super+Alt+→ / ← | Brightness ±10% |
| Super+Alt+Space | Play / pause (global) |
| Super+Alt+. / Super+Alt+, | Next / previous track (global) |
| F8 / Super+F12 | Rotate screen (landscape ↔ portrait) |
| Super+Ctrl+S | Session restore at next login: on/off (layout autosaved every minute) |
| Super+Ctrl+Shift+S | Session restore: force off |

## Top bar (mouse)
| Where | Action |
|---|---|
| Home button (left-most) | Control centre (Home, audio, display, network, Bluetooth, weather, calendar…) |
| CPU/RAM or GPU/VRAM pill | Hover = percentages, click = btop |
| Moon button | Click = night-light schedule on/off, right-click = force on/off |
| Recorder button | Start/stop screen recording |
| Coffee cup (next to the moon) | Caffeine: keep screen awake (no lock, no screen-off) until clicked again |

## yazi (Super+E)
| Keys | Action |
|---|---|
| H J K L / arrows | Navigate (left = parent folder, right = open folder) |
| Enter | Open file with the default app |
| Space | Select |
| y / x / p | Copy / cut / paste |
| d / D | Move to trash / delete permanently |
| a | New file (end with `/` for a folder) |
| r | Rename |
| . | Show/hide hidden files |
| / | Find in the current folder |
| s | Search file names below (fd) |
| z | Jump to a frequent folder (zoxide) |
| t | New tab |
| ~ | Help |
| q | Quit |

## Terminal (fish)
| Command | Action |
|---|---|
| `y` | Open yazi. On quit, the terminal stays in the folder you were browsing |
| `z name` | Jump to the most-used folder matching "name" |
| `~/.config/hypr/scripts/hypr-session save NAME` / `restore NAME` / `list` | Named window layouts |
| `~/hypr-setup/doctor.sh` | Check the whole setup |

## Zathura (PDF reader)
| Keys | Action |
|---|---|
| j / k | Scroll down / up |
| J / K | Next / previous page |
| gg / G | First / last page |
| / | Search (n / N = next / previous match) |
| + / - | Zoom in / out |
| a / s | Fit page / fit width |
| d | Two-page view |
| r | Rotate |
| Tab | Table of contents |
| Ctrl+R | Dark mode for pages on/off |
| q | Quit |
