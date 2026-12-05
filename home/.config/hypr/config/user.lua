-- ============================================================================
-- user.lua: personal overrides. Sourced LAST from hyprland.lua.
-- CachyOS files in this folder stay stock (except MONITOR1/TERMINAL in
-- variables.lua), so updates can be merged with meld. Put tweaks here.
-- ============================================================================

------------------
---- MONITOR -----
------------------
-- MSI G274QPF E2 on DP-1: 2560x1440 @ 180 Hz max, VRR range 48-180 Hz (EDID)
-- vrr = 2  -> VRR in fullscreen only (desktop doesn't flicker, games get VRR)
-- bitdepth = 8 / no HDR -> plain SDR
hl.monitor({
    output   = "DP-1",
    mode     = "2560x1440@180",
    position = "0x0",
    scale    = 1,
    vrr      = 2,
    bitdepth = 8,
    transform = 0,          -- 0 landscape, 3 portrait (F8 or Super+F12 toggle, see scripts/toggle-rotation.sh)
})

hl.config({
    misc = {
        vrr = 2,                -- global fallback, same as the monitor rule (CachyOS default: 3)
    },
    render = {
        -- Don't flip the monitor into HDR when a fullscreen app asks for it (browser F11, videos, games).
        -- Hyprland default is 1 (auto-switch to HDR). Set 1 again to re-enable.
        cm_auto_hdr = 0,
    },
    -- Animations tick on monitor frames by default (debug.vfr = true), so they
    -- already run at 180 Hz. Nothing to change here.

    ----------------
    ---- GAMING ----
    ----------------
    general = {
        -- OFF: on NVIDIA, entering the fullscreen game workspace toggles VRR (a modeset), and
        -- Hyprland sent that modeset as an async (tearing) flip -> the driver rejected it
        -- ("ALLOW_MODESET PAGE_FLIP_ASYNC: Invalid argument", 24k times) = frozen screen.
        -- VRR (vrr = 2) already removes stutter/tearing below 180 fps.
        allow_tearing = false,
    },

    ---------------
    ---- INPUT ----
    ---------------
    -- Copied from KDE: kcminputrc has no overrides (KDE/libinput defaults),
    -- kxkbrc only sets Model=logitech_base (layout = default "us").
    input = {
        kb_layout     = "us",
        kb_model      = "logitech_base",
        accel_profile = "adaptive", -- KDE default (CachyOS default is "flat")
        sensitivity   = 0.0,
        repeat_delay  = 600,        -- KDE default
        repeat_rate   = 25,         -- KDE default
    },
    -- If the cursor glitches on NVIDIA, uncomment (don't touch environment.d):
    -- cursor = { no_hardware_cursors = 1 },
})

-- Fullscreen Steam/Proton games and gamescope present immediately (tearing),
-- like KDE's "allow tearing". Tearing only happens while the window is fullscreen.
-- (disabled, see allow_tearing above)
-- hl.window_rule({
--     name      = "game-tearing",
--     match     = { class = "^(steam_app_.*|gamescope)$" },
--     immediate = true,
-- })

-- KRunner (Alt+Space) floats instead of tiling
hl.window_rule({ name = "krunner", match = { class = "^(org\\.kde\\.krunner|krunner)$" }, float = true, center = true })

-- ============================================================================
-- LOOK: ported from R7rainz/dotfiles hyprland.conf + window_rules.conf
-- (overrides CachyOS decorations.lua / animations.lua / windowrules.lua)
-- ============================================================================
local R7 = {               -- R7rainz palette (same as noctalia/palettes/R7rainz.json)
    bg      = "rgba(141316ff)",
    fg      = "rgba(e6e1e6ff)",
    pink    = "rgba(eeb8cbff)",
    purple  = "rgba(cbbeffff)",
    red     = "rgba(ffb4abff)",
    dim     = "rgba(49454eff)",
}

hl.config({
    general = {
        gaps_in     = 5,
        gaps_out    = 10,
        border_size = 0,          -- his look: borderless, focus shown by dim + shadow
        col = {                   -- used if you set border_size > 0
            active_border   = { colors = { R7.pink, R7.purple }, angle = 45 },
            inactive_border = R7.dim,
        },
    },
    group = {
        col = {
            border_active          = R7.purple,
            border_inactive        = R7.bg,
            border_locked_active   = R7.red,
            border_locked_inactive = R7.bg,
        },
        groupbar = {
            col = {
                active          = R7.purple,
                inactive        = R7.bg,
                locked_active   = R7.red,
                locked_inactive = R7.bg,
            },
        },
    },
    decoration = {
        rounding         = 16,
        active_opacity   = 1.0,
        inactive_opacity = 0.95,
        dim_inactive     = true,
        dim_strength     = 0.05,
        shadow = {
            enabled        = true,
            range          = 60,
            render_power   = 3,
            color          = "rgba(00000066)",
            color_inactive = "rgba(00000033)",
            offset         = { 0, 15 },
            scale          = 1.0,
        },
        blur = {
            enabled            = true,
            size               = 12,      -- his: 12 (you asked for stronger blur)
            passes             = 4,       -- his: 3; 4 = stronger frosted look
            new_optimizations  = true,
            xray               = false,
            noise              = 0.0117,
            contrast           = 1.0,
            brightness         = 1.0,
            vibrancy           = 0.1696,
            vibrancy_darkness  = 0.0,
            popups             = true,
            popups_ignorealpha = 0.6,
            special            = true,    -- blur behind the scratchpad too
        },
    },
    misc = {
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
    },
})

-- Animations (his curves/speeds). Skipped: his looping "borderangle" (borders are 0 and it
-- forces constant redraws at 180 Hz).
hl.curve("r7spring",    { type = "bezier", points = { {0.175, 0.885}, {0.32, 1.275} } })
hl.curve("r7whip",      { type = "bezier", points = { {0.05, 0.9},    {0.1, 1.1}    } })
hl.curve("r7blackHole", { type = "bezier", points = { {0.55, 0.085},  {0.68, 0.53}  } })

hl.animation({ leaf = "windowsIn",           enabled = true, speed = 5,   bezier = "r7spring",    style = "popin 50%" })
hl.animation({ leaf = "windowsOut",          enabled = true, speed = 2.5, bezier = "r7blackHole", style = "popin 80%" })
hl.animation({ leaf = "windowsMove",         enabled = true, speed = 4,   bezier = "r7whip",      style = "slide" })
hl.animation({ leaf = "border",              enabled = true, speed = 3,   bezier = "r7whip" })
hl.animation({ leaf = "fadeShadow",          enabled = true, speed = 3,   bezier = "r7blackHole" })
hl.animation({ leaf = "fade",                enabled = true, speed = 3,   bezier = "r7whip" })
hl.animation({ leaf = "fadeIn",              enabled = true, speed = 3,   bezier = "r7whip" })
hl.animation({ leaf = "fadeOut",             enabled = true, speed = 3,   bezier = "r7blackHole" })
hl.animation({ leaf = "workspaces",          enabled = true, speed = 6,   bezier = "r7whip",      style = "slidefade 50%" })
hl.animation({ leaf = "specialWorkspaceIn",  enabled = true, speed = 5,   bezier = "r7whip",      style = "slidevert" })
hl.animation({ leaf = "specialWorkspaceOut", enabled = true, speed = 5,   bezier = "r7whip",      style = "slidevert" })
hl.animation({ leaf = "layersIn",            enabled = true, speed = 4,   bezier = "r7spring",    style = "fade" })
hl.animation({ leaf = "layersOut",           enabled = true, speed = 2.5, bezier = "r7blackHole", style = "fade" })

-- Window rules (his, translated; only for apps you have or that apply generally)
local opaque = "^(firefox|chromium|google-chrome|brave-browser|zen)$"
hl.window_rule({ name = "r7-browsers-opaque", match = { class = opaque }, opacity = "1.0 override" })
hl.window_rule({ name = "r7-terminals",       match = { class = "^(com\\.mitchellh\\.ghostty|ghostty|kitty|Alacritty)$" }, opacity = "0.96 override" })
hl.window_rule({ name = "r7-about",  match = { title = "^(About .*)$" },              float = true, size = { 500, 400 }, center = true })
hl.window_rule({ name = "r7-alerts", match = { title = "^(Error|Warning|Alert)$" },   float = true, center = true, opacity = "0.98 override" })
hl.window_rule({ name = "r7-sysmon", match = { class = "^(btop|htop|org\\.kde\\.plasma-systemmonitor|io\\.missioncenter\\.MissionCenter)$" }, float = true, size = { 900, 700 }, center = true })
hl.window_rule({ name = "r7-viewers", match = { class = "^(org\\.kde\\.gwenview|mpv|vlc)$" }, float = true, size = { 1100, 750 }, center = true })
hl.window_rule({ name = "r7-small-utils", match = { class = "^(org\\.kde\\.kcalc|org\\.kde\\.ark|org\\.keepassxc\\.KeePassXC|Bitwarden|pavucontrol|org\\.pulseaudio\\.pavucontrol)$" }, float = true, center = true })

-- His layer rule: lighter blur threshold for the dock (CachyOS's noctalia rule already blurs panels)
hl.layer_rule({ name = "r7-noctalia-dock", match = { namespace = "^noctalia-dock$" }, blur = true, ignore_alpha = 0.3, no_anim = true })

-- swash (screenshot annotator): open wide enough for its whole toolbar
hl.window_rule({ name = "swash-size", match = { class = "^(.*swash)$" }, float = true, size = { 1400, 900 }, center = true })

-- Start on workspace 1, not "gaming". CachyOS workspaces.lua marks name:gaming as the
-- monitor's default before workspace 1; override it here (stock file stays untouched).
hl.workspace_rule({ workspace = "name:gaming", monitor = PRIMARY_MONITOR, default = false })
hl.workspace_rule({ workspace = "1",           monitor = MONITOR1,        default = true, persistent = true })
-- Belt and braces: after login, focus workspace 1 even if a game/Steam window opened first.
hl.on("hyprland.start", function ()
    hl.dispatch(hl.dsp.focus({ workspace = 1 }))
    -- Session: restore if Super+Ctrl+S armed it, then autosave the layout every minute
    hl.exec_cmd("uwsm app -- ~/.config/hypr/scripts/hypr-session login")
end)

-- Autostart (Hyprland only). KDE Connect: not wanted in Hyprland (see ~/.config/autostart override).
hl.on("hyprland.start", function ()
    hl.exec_cmd("uwsm app -- steam -silent")           -- tray only, no window
    hl.exec_cmd("uwsm app -- discord --start-minimized")
    hl.exec_cmd("uwsm app -- Telegram -startintray")
    hl.exec_cmd("uwsm app -- ~/.config/hypr/scripts/gaming-dnd")   -- DND only on the gaming workspace
end)

-- yazi (Super+E): floating file-manager window
hl.window_rule({ name = "yazi-float", match = { class = "^(dev\\.yazi\\.files)$" }, float = true, size = { 1500, 900 }, center = true })

-- Super+F1 keybind cheat sheet: floating, centred
hl.window_rule({ name = "cheatsheet-float", match = { class = "^(dev\\.cheatsheet)$" }, float = true, size = { 2440, 1150 }, center = true })

-- btop (Ctrl+Shift+Esc, or click a stat pill): floating, big enough for btop's minimum 80x36
hl.window_rule({ name = "btop-float", match = { class = "^(dev\\.btop)$" }, float = true, size = { 1400, 900 }, center = true })
