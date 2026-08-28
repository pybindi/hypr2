
-- Hyprland config - black & white theme


------------------
---- MONITORS ----
------------------

hl.monitor({
    output   = "",
    mode     = "preferred",
    position = "auto",
    scale    = "auto",
})


---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "dolphin"
local menu        = "rofi -show drun -show-icons"


-------------------
---- AUTOSTART ----
-------------------

hl.on("hyprland.start", function()
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("waybar")
    hl.exec_cmd("nm-applet")
    hl.exec_cmd("dunst")
end)


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_SIZE", "24")
hl.env("HYPRCURSOR_SIZE", "24")
hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")
hl.env("GTK_THEME", "Adwaita:dark")

-- NVIDIA / hardware acceleration
hl.env("LIBVA_DRIVER_NAME", "nvidia")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("WLR_NO_HARDWARE_CURSORS", "1")


-----------------------
----- PERMISSIONS -----
-----------------------

hl.config({
    ecosystem = {
        enforce_permissions = true,
    },
})

hl.permission("/usr/(bin|local/bin)/grim", "screencopy", "allow")
hl.permission("/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", "screencopy", "allow")


-----------------------
---- LOOK AND FEEL ----
-----------------------

hl.config({
    general = {
        gaps_in  = 8,
        gaps_out = 14,

        border_size = 2,

        col = {
            active_border   = { colors = {"#ffffff", "#666666"}, angle = 135 },
            inactive_border = "rgba(45, 45, 45, 0.8)",
        },

        resize_on_border = true,
        allow_tearing    = false,
        layout           = "dwindle",
    },

    decoration = {
        rounding       = 14,
        rounding_power = 3,

        -- Active windows fully opaque, inactive slightly transparent
        active_opacity   = 1.0,
        inactive_opacity = 0.92,

        shadow = {
            enabled      = true,
            range        = 30,
            render_power = 4,
            color        = "rgba(0, 0, 0, 0.75)",
            offset       = "0, 8",
        },

        blur = {
            enabled    = true,
            size       = 12,
            passes     = 4,
            vibrancy   = 0.3,
            noise      = 0.02,
            contrast   = 1.2,
            brightness = 0.85,
            new_optimizations = true,
            xray       = true,
            popups     = true,
        },

    },

    animations = {
        enabled = true,
    },
})

-- Bezier curves
hl.curve("easeOutExpo",  { type = "bezier", points = { {0.16, 1},  {0.3, 1} } })
hl.curve("easeInOut",    { type = "bezier", points = { {0.65, 0},  {0.35, 1} } })
hl.curve("linear",       { type = "bezier", points = { {0, 0},     {1, 1} } })

-- Springs
hl.curve("bounce",       { type = "spring", mass = 0.6, stiffness = 300, dampening = 20 })

hl.animation({ leaf = "windows",       enabled = true, speed = 3,   spring = "bounce",  style = "popin 85%" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 3,   spring = "bounce",  style = "popin 85%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 2,   bezier = "easeInOut", style = "popin 85%" })
hl.animation({ leaf = "border",        enabled = true, speed = 8,   bezier = "easeOutExpo" })
hl.animation({ leaf = "fade",          enabled = true, speed = 5,   bezier = "linear" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 3,   bezier = "easeOutExpo" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 2,   bezier = "linear" })
hl.animation({ leaf = "layers",        enabled = true, speed = 4,   bezier = "easeOutExpo", style = "fade" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,   bezier = "easeOutExpo", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 2,   bezier = "easeInOut",   style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 3,   bezier = "easeOutExpo" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 2,   bezier = "linear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 3,   bezier = "easeOutExpo", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 3,   bezier = "easeOutExpo", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 2,   bezier = "linear",      style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 6,   bezier = "easeOutExpo" })
hl.animation({ leaf = "global",        enabled = true, speed = 10,  bezier = "easeOutExpo" })


----------------
----  MISC  ----
----------------

hl.config({
    misc = {
        force_default_wallpaper  = 0,
        disable_hyprland_logo    = true,
        disable_splash_rendering = true,
        mouse_move_enables_dpms  = true,
        key_press_enables_dpms  = true,
        animate_manual_resizes   = true,
        animate_mouse_windowdragging = true,
    },
})


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout     = "us,ru",
        kb_variant    = ",",
        kb_options    = "grp:alt_shift_toggle",
        follow_mouse  = 1,
        sensitivity   = 0,
        accel_profile = "flat",
        touchpad = {
            natural_scroll = true,
            tap_to_click   = true,
            drag_lock      = true,
        },
    },
})

hl.gesture({
    fingers    = 3,
    direction  = "horizontal",
    action     = "workspace",
})


-----------------------------
---- LAYOUT CONFIGURATION ---
-----------------------------

hl.config({
    dwindle = {
        preserve_split = true,
        force_split    = 2,
    },
})

hl.config({
    master = {
        new_status      = "master",
        new_on_top      = true,
        mfact           = 0.55,
        orientation     = "left",
    },
})


-----------------------------
---- WINDOW RULES ----------
-----------------------------

-- Layer blur for waybar and special layers
hl.layer_rule({
    name  = "blur-waybar",
    match = { namespace = "^waybar$" },
    blur  = true,
})

hl.layer_rule({
    name  = "blur-notification",
    match = { namespace = "^dunst$" },
    blur  = true,
})

-- Float certain apps
hl.window_rule({
    name  = "float-settings",
    match = { class = "pavucontrol|nm-connection-editor|nm-applet" },
    float = true,
})

hl.window_rule({
    name  = "float-screenshot",
    match = { class = "grimblast|slurp" },
    float = true,
})

-- Opacity rules for specific apps
hl.window_rule({
    name  = "opacity-terminal",
    match = { class = "^kitty$" },
    opacity = "0.95 0.85",
})

hl.window_rule({
    name  = "opacity-browser",
    match = { class = "^(firefox|chromium|google-chrome)$" },
    opacity = "1.0 0.9",
})

-- Fix XWayland dragging issues
hl.window_rule({
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },
    no_focus = true,
})

-- Suppress maximize events
hl.window_rule({
    name  = "suppress-maximize",
    match = { class = ".*" },
    suppress_event = "maximize",
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "SUPER"

-- Layout toggle (explicit) via SUPER+Space
hl.bind(mainMod .. " + space", hl.dsp.exec_cmd("hyprctl switchxkblayout all next"))

-- App launchers
hl.bind(mainMod .. " + Return",  hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + C",       hl.dsp.window.close())
hl.bind(mainMod .. " + E",       hl.dsp.exec_cmd(fileManager))
hl.bind(mainMod .. " + R",       hl.dsp.exec_cmd(menu))
hl.bind(mainMod .. " + V",       hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P",       hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J",       hl.dsp.layout("togglesplit"))

-- Logout / power menu
hl.bind(mainMod .. " + Escape",  hl.dsp.exec_cmd("~/.local/bin/powermenu"))

-- Screenshot
hl.bind("Print",             hl.dsp.exec_cmd("grimblast --notify copysave screen"))
hl.bind("SHIFT + Print",     hl.dsp.exec_cmd("grimblast --notify copysave area"))

-- Focus movement
hl.bind(mainMod .. " + left",     hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right",    hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",       hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",     hl.dsp.focus({ direction = "down" }))
hl.bind(mainMod .. " + h",        hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + l",        hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + k",        hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + j",        hl.dsp.focus({ direction = "down" }))

-- Move windows
hl.bind(mainMod .. " + SHIFT + left",     hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + right",    hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + up",       hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + down",     hl.dsp.window.move({ direction = "down" }))
hl.bind(mainMod .. " + SHIFT + h",        hl.dsp.window.move({ direction = "left" }))
hl.bind(mainMod .. " + SHIFT + l",        hl.dsp.window.move({ direction = "right" }))
hl.bind(mainMod .. " + SHIFT + k",        hl.dsp.window.move({ direction = "up" }))
hl.bind(mainMod .. " + SHIFT + j",        hl.dsp.window.move({ direction = "down" }))

-- Workspaces
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll workspaces
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Mouse bindings
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Media keys
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),   { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),        { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),       { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),                    { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),                    { locked = true, repeating = true })

-- Player controls
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })
