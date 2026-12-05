# Hyprland Keybinds

`Super` = Windows key · binds: `~/.config/hypr/config/user-binds.lua` · `q` closes this sheet

## Apps
| Keys | Action |
|---|---|
| Super+Q / Super+Enter | Ghostty |
| Super+B | Firefox |
| Super+E / Super+Shift+E | yazi (floating) / Dolphin |
| Ctrl+Shift+Esc | btop |

## Noctalia
| Keys | Action |
|---|---|
| Super+R / Super+Space / Alt+Space | Launcher |
| Super+. | Emoji picker |
| Super+V | Clipboard history |
| Super+W | Wallpaper picker |
| Super+X / Super+A | Control centre / notifications |
| Super+Z | Noctalia settings |
| Super+N | Night light force on/off |
| Super+L | Lock |
| Super+Alt+C | Power menu |
| Super+Tab / Alt+Tab | Window switcher / cycle windows |

## Launcher modes (type in the launcher)
| Type | Does |
|---|---|
| `/` | List all modes |
| `/calc 2*3.5` | Calculator (also currency conversion) |
| `/emo heart` | Emoji |
| `/win name` | Jump to an open window |
| `/wall` | Wallpapers |
| `/pan` | Open any Noctalia panel |
| `/session` | Lock / log out / reboot / shut down |

## Screenshots & recording
| Keys | Action |
|---|---|
| Print / Super+Shift+S | Region screenshot → clipboard + file + annotate |
| Super+Print / Alt+Print | Full screen / focused window |
| Super+Shift+R | Record region (press again to stop) |
| Super+Ctrl+R | Record whole monitor |
| Super+Alt+R | Record via picker (window or screen) |
| Super+Alt+A / Super+Alt+M | Recording: system audio / mic on-off |
| Super+Shift+P | Colour picker (copies hex) |

## Windows
| Keys | Action |
|---|---|
| Super+C | Close |
| Super+Escape | Click a window to force-kill it |
| Super+F / Super+D | Fullscreen / maximise (keeps bar) |
| Super+T | Float on/off |
| Super+P | Pseudo-tile |
| Super+\ | Flip split direction |
| Super+Arrows / H J K | Focus (Super+L is lock) |
| Super+Shift+Arrows / HJKL | Move window |
| Super+Ctrl+Arrows / HJKL | Resize (hold) |
| Super + left / right drag | Move / resize with the mouse |
| Super+- / Super+= | Zoom out / in |
| Super+Shift+M | Log out of Hyprland |

## Workspaces
| Keys | Action |
|---|---|
| Super+1…0 / Super+Shift+1…0 | Go to / send window to workspace 1–10 |
| Super+Scroll | Next / previous workspace |
| Super+G | `gaming` workspace (games open here; notifications held) |
| Super+S / Super+Alt+S | Scratchpad show-hide / send window there |
| *(games)* | Open on the `gaming` workspace automatically |

## System
| Keys | Action |
|---|---|
| Super+Alt+↑ / ↓ | Volume ±5% (works in games and on the lock screen) |
| Super+Alt+→ / ← | Brightness ±10% |
| Volume keys / Mute / Mic mute | Volume with on-screen popup |
| Play-Pause / Next / Previous keys | Media control |
| Brightness keys | Monitor brightness |
| Super+Alt+Space | Play / pause |
| Super+Alt+. / , | Next / previous track |
| F8 / Super+F12 | Rotate screen |
| Super+Ctrl+S | Restore windows at next login: on/off |
| Super+Ctrl+Shift+S | …force off |
| Super+F1 | This sheet |

## Top bar (mouse)
| Where | Action |
|---|---|
| Home button | Control centre |
| CPU/RAM, GPU/VRAM pills | Hover = %, click = btop |
| Moon | Click = schedule on/off, right-click = force |
| Coffee cup | Caffeine: screen stays awake until clicked again |
| Recorder | Start / stop recording |

## Ghostty
| Keys | Action |
|---|---|
| Ctrl+Shift+C / V | Copy / paste |
| Ctrl+Shift+T / Ctrl+Shift+W | New tab / close tab |
| Alt+1…8 / Ctrl+Tab | Go to tab / next tab |
| Ctrl+Shift+O / Ctrl+Shift+E | Split right / split down |
| Ctrl+Alt+Arrows | Move between splits |
| Super+Ctrl+Shift+Arrows | Resize split |
| Ctrl+Shift+Enter | Zoom the current split |
| Ctrl+Shift+F | Search scrollback |
| Ctrl+Shift+↑ / ↓ | Jump to previous / next prompt |
| Ctrl+Shift+P | Command palette |
| Ctrl+= / Ctrl+- / Ctrl+0 | Font bigger / smaller / reset |
| Ctrl+Shift+, | Reload Ghostty config |

## Shell (fish)
| Type | Does |
|---|---|
| `y` | yazi; on quit the shell stays in that folder |
| `z name` | Jump to a frequent folder |
| `~/.config/hypr/scripts/hypr-session save NAME` / `restore NAME` / `list` | Named window layouts |
| `dots-save "msg"` | Save config to GitHub |
| `~/hypr-setup/doctor.sh` | Check the whole setup |

## yazi (Super+E)
| Keys | Action |
|---|---|
| H J K L / arrows | Navigate (left = parent, right = open folder) |
| Enter | Open with the default app |
| Space | Select |
| y / x / p | Copy / cut / paste |
| d / D | Trash / delete permanently |
| a / r | New file (end with `/` = folder) / rename |
| . | Hidden files on/off |
| s / z | Search names below (fd) / jump with zoxide |
| t | New tab |
| / | Find in the current folder |
| ~ | Help |
| q | Quit |

## Dolphin (Super+Shift+E)
| Keys | Action |
|---|---|
| F3 | Split view |
| F4 | Terminal panel |
| Ctrl+L | Type a path |
| Ctrl+H | Hidden files on/off |
| Ctrl+T | New tab |

## Zathura (PDFs)
| Keys | Action |
|---|---|
| j / k | Scroll down / up |
| J / K | Next / previous page |
| gg / G | First / last page |
| / | Search (n / N = next / previous) |
| + / - | Zoom in / out |
| a / s | Fit page / fit width |
| d | Two-page view |
| r | Rotate |
| Tab | Table of contents |
| Ctrl+R | Dark pages on/off |
| q | Quit |
