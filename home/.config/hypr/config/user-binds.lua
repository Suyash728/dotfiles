-- ============================================================================
-- user-binds.lua: YOUR keybinds. Replaces CachyOS's config/binds.lua, which
-- stays on disk untouched for reference/meld. Base = your old Hyprland binds,
-- plus your changes (~/hypr-setup/decisions.md) and non-clashing CachyOS extras.
-- ============================================================================

local mainMod = "SUPER"
local noct    = "noctalia msg "
local app     = "uwsm app -- "            -- launch apps as systemd units (uwsm)
local term    = app .. "ghostty"

-------------------
---- APPS ---------
-------------------
hl.bind(mainMod .. " + Q",      hl.dsp.exec_cmd(term))
hl.bind(mainMod .. " + Return", hl.dsp.exec_cmd(term))
hl.bind(mainMod .. " + B",      hl.dsp.exec_cmd(app .. BROWSER))
hl.bind(mainMod .. " + E",         hl.dsp.exec_cmd(term .. " --class=dev.yazi.files --title=yazi -e yazi"))   -- yazi (terminal file manager)
hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(app .. FILE_MANAGER))                                       -- Dolphin
hl.bind("CONTROL + SHIFT + Escape", hl.dsp.exec_cmd(term .. " --class=dev.btop --title=btop -e btop --force-utf"))   -- CachyOS (--force-utf: locale is en_IN, see decisions.md)

-------------------
---- NOCTALIA -----
-------------------
hl.bind(mainMod .. " + R",       hl.dsp.exec_cmd(noct .. "panel-toggle launcher"))
hl.bind(mainMod .. " + Space",   hl.dsp.exec_cmd(noct .. "panel-toggle launcher"))
hl.bind("ALT + Space",            hl.dsp.exec_cmd(noct .. "panel-toggle launcher"))   -- was KRunner
hl.bind(mainMod .. " + period",  hl.dsp.exec_cmd(noct .. "panel-toggle launcher /emo"))   -- CachyOS: emoji
hl.bind(mainMod .. " + V",       hl.dsp.exec_cmd(noct .. "panel-toggle clipboard"))
hl.bind(mainMod .. " + W",       hl.dsp.exec_cmd(noct .. "panel-toggle wallpaper"))
hl.bind(mainMod .. " + N",       hl.dsp.exec_cmd(noct .. "nightlight-force-toggle"))
hl.bind(mainMod .. " + L",       hl.dsp.exec_cmd(noct .. "session lock"))
hl.bind(mainMod .. " + Z",       hl.dsp.exec_cmd(noct .. "settings-toggle"))                 -- CachyOS
hl.bind(mainMod .. " + X",       hl.dsp.exec_cmd(noct .. "panel-toggle control-center"))     -- CachyOS
hl.bind(mainMod .. " + A",       hl.dsp.exec_cmd(noct .. "panel-toggle control-center notifications")) -- CachyOS
hl.bind(mainMod .. " + ALT + C", hl.dsp.exec_cmd(noct .. "panel-toggle session"))           -- CachyOS: power menu
hl.bind(mainMod .. " + Tab",     hl.dsp.exec_cmd(noct .. "window-switcher"))                 -- CachyOS
hl.bind(mainMod .. " + F1",      hl.dsp.exec_cmd(term .. " --class=dev.cheatsheet --title=Keybinds -e ~/.config/hypr/scripts/cheatsheet.sh"))  -- keybind cheat sheet
hl.bind("ALT + Tab",             hl.dsp.window.cycle_next())                                  -- CachyOS

-- Screenshots: saved to ~/Pictures/Screenshots, copied to the clipboard, opened in swash
hl.bind("Print",                   hl.dsp.exec_cmd(noct .. "screenshot-region"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(noct .. "screenshot-region"))
hl.bind(mainMod .. " + Print",     hl.dsp.exec_cmd(noct .. "screenshot-fullscreen"))         -- CachyOS
hl.bind("ALT + Print",             hl.dsp.exec_cmd(noct .. "screenshot-window"))             -- focused window

-- Screen recording (Noctalia screen_recorder plugin -> gpu-screen-recorder, ~/Videos/Recordings)
-- Each key starts that kind of recording; pressing it again (or any of them) stops.
local rec = noct .. "plugin noctalia/screen_recorder:service all toggle "
hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd(rec .. "region"))    -- drag a region
hl.bind(mainMod .. " + CTRL + R",  hl.dsp.exec_cmd(rec .. "focused"))   -- whole monitor
hl.bind(mainMod .. " + ALT + R",   hl.dsp.exec_cmd(rec .. "portal"))    -- pick a window (or screen/region) in the portal dialog
hl.bind(mainMod .. " + ALT + A",   hl.dsp.exec_cmd("~/.config/hypr/scripts/rec-audio.sh system")) -- toggle system audio
hl.bind(mainMod .. " + ALT + M",   hl.dsp.exec_cmd("~/.config/hypr/scripts/rec-audio.sh mic"))    -- toggle microphone
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd("hyprpicker -a -n"))                      -- CachyOS colour picker (was Super+P)

-------------------
---- WINDOWS ------
-------------------
hl.bind(mainMod .. " + C",          hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + M",  hl.dsp.exit())                     -- moved from Super+M
hl.bind(mainMod .. " + Escape",     hl.dsp.exec_cmd("hyprctl kill"))   -- CachyOS: click a window to kill it
hl.bind(mainMod .. " + F",          hl.dsp.window.fullscreen({ mode = 0 }))
hl.bind(mainMod .. " + D",          hl.dsp.window.fullscreen({ mode = 1 }))   -- CachyOS: maximise
hl.bind(mainMod .. " + T",          hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P",          hl.dsp.window.pseudo())
hl.bind(mainMod .. " + backslash",  hl.dsp.layout("togglesplit"))

-- Focus (arrows + h/j/k; Super+L is lock, so use Super+Right for "right")
local dirs = { left = "left", right = "right", up = "up", down = "down", h = "left", j = "down", k = "up" }
for key, d in pairs(dirs) do
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ direction = d }))
end

-- Move window (Shift) and resize (Ctrl), arrows + hjkl
local moveDirs = { left = "l", right = "r", up = "u", down = "d", h = "l", l = "r", k = "u", j = "d" }
local resize   = { l = { -20, 0 }, r = { 20, 0 }, u = { 0, -20 }, d = { 0, 20 } }
for key, d in pairs(moveDirs) do
    hl.bind(mainMod .. " + SHIFT + " .. key,   hl.dsp.window.move({ direction = d }))
    hl.bind(mainMod .. " + CONTROL + " .. key, hl.dsp.window.resize({ x = resize[d][1], y = resize[d][2] }), { repeating = true })
end

-- Mouse: Super + left drag = move, Super + right drag = resize
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

-- Zoom (CachyOS)
local function zoom(step)
    local z = hl.get_config("cursor:zoom_factor") + step
    hl.config({ cursor = { zoom_factor = math.max(1.0, math.min(3.0, z)) } })
end
hl.bind(mainMod .. " + minus", function() zoom(-0.3) end, { repeating = true })
hl.bind(mainMod .. " + equal", function() zoom(0.3) end,  { repeating = true })

-------------------
---- WORKSPACES ---
-------------------
for i = 1, 10 do
    local key = tostring(i % 10)
    hl.bind(mainMod .. " + " .. key,           hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key,   hl.dsp.window.move({ workspace = i }))
end
hl.bind(mainMod .. " + G",          hl.dsp.focus({ workspace = "name:gaming" }))   -- jump to the gaming workspace
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Scratchpad
hl.bind(mainMod .. " + S",       hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + ALT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-------------------
---- HARDWARE -----
-------------------
-- Noctalia handles these so the OSD shows
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noct .. "volume-up"),   { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noct .. "volume-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd(noct .. "volume-mute"), { locked = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd(noct .. "mic-mute"),    { locked = true })
hl.bind("XF86AudioPlay",        hl.dsp.exec_cmd(noct .. "media toggle"),   { locked = true })
hl.bind("XF86AudioPause",       hl.dsp.exec_cmd(noct .. "media toggle"),   { locked = true })
hl.bind("XF86AudioNext",        hl.dsp.exec_cmd(noct .. "media next"),     { locked = true })
hl.bind("XF86AudioPrev",        hl.dsp.exec_cmd(noct .. "media previous"), { locked = true })
hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(noct .. "brightness-up"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(noct .. "brightness-down"), { locked = true, repeating = true })

-- Global volume / brightness on Super+Alt+arrows (work in games and on the lock screen)
hl.bind(mainMod .. " + ALT + up",    hl.dsp.exec_cmd(noct .. "volume-up 5"),       { locked = true, repeating = true })
hl.bind(mainMod .. " + ALT + down",  hl.dsp.exec_cmd(noct .. "volume-down 5"),     { locked = true, repeating = true })
hl.bind(mainMod .. " + ALT + right", hl.dsp.exec_cmd(noct .. "brightness-up 10"),  { locked = true, repeating = true })
hl.bind(mainMod .. " + ALT + left",  hl.dsp.exec_cmd(noct .. "brightness-down 10"),{ locked = true, repeating = true })

-- Global media control on Super+Alt (work in games and on the lock screen)
hl.bind(mainMod .. " + ALT + Space",  hl.dsp.exec_cmd(noct .. "media toggle"),   { locked = true })
hl.bind(mainMod .. " + ALT + period", hl.dsp.exec_cmd(noct .. "media next"),     { locked = true })   -- . = >
hl.bind(mainMod .. " + ALT + comma",  hl.dsp.exec_cmd(noct .. "media previous"), { locked = true })   -- , = <

-- Rotation toggle (landscape <-> portrait): F8 or Super+F12
local rotate = os.getenv("HOME") .. "/.config/hypr/scripts/toggle-rotation.sh"
hl.bind("F8",                    hl.dsp.exec_cmd(rotate))   -- F12 left free for Steam/browser/games
hl.bind(mainMod .. " + F12",     hl.dsp.exec_cmd(rotate))

-- Session save/restore (scripts/hypr-session; snapshots in ~/.local/state/hypr-session)
hl.bind(mainMod .. " + CTRL + S",         hl.dsp.exec_cmd("~/.config/hypr/scripts/hypr-session toggle"))   -- restore at next login: on/off
hl.bind(mainMod .. " + CTRL + SHIFT + S", hl.dsp.exec_cmd("~/.config/hypr/scripts/hypr-session cancel"))   -- force off
