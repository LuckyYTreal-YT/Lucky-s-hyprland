-- =========================================================
-- LUCKYOS | HYPRLAND CONFIGURATION
-- Theme: Dark Synthwave / Electric Violet
-- =========================================================


hl.env("XCURSOR_THEME", "LyraR-cursors")
hl.env("XCURSOR_SIZE", "24")

-- =========================================================
-- KEYBINDINGS | CORE
-- =========================================================

hl.bind("SUPER + SPACE", hl.dsp.exec_cmd("kitty --start-as=normal"))
hl.bind("SUPER + Q", hl.dsp.window.close())
hl.bind("SUPER + F", hl.dsp.window.float({ action = "toggle" }))


-- =========================================================
-- WORKSPACES | NAVIGATION
-- =========================================================

hl.bind("SUPER + 1", hl.dsp.focus({ workspace = 1 }))
hl.bind("SUPER + 2", hl.dsp.focus({ workspace = 2 }))
hl.bind("SUPER + 3", hl.dsp.focus({ workspace = 3 }))
hl.bind("SUPER + 4", hl.dsp.focus({ workspace = 4 }))
hl.bind("SUPER + 5", hl.dsp.focus({ workspace = 5 }))
hl.bind("SUPER + 6", hl.dsp.focus({ workspace = 6 }))
hl.bind("SUPER + 7", hl.dsp.focus({ workspace = 7 }))
hl.bind("SUPER + 8", hl.dsp.focus({ workspace = 8 }))
hl.bind("SUPER + 9", hl.dsp.focus({ workspace = 9 }))
hl.bind("SUPER + 0", hl.dsp.focus({ workspace = 10 }))

-- Move active window between workspaces
hl.bind("SUPER + RIGHT", hl.dsp.window.move({ workspace = "+1" }))
hl.bind("SUPER + LEFT", hl.dsp.window.move({ workspace = "-1" }))


-- =========================================================
-- KEYBINDINGS | APPLICATIONS
-- =========================================================

-- Development
hl.bind("SUPER + V", hl.dsp.exec_cmd("code"))
hl.bind("SUPER + C", hl.dsp.exec_cmd("clion"))
hl.bind("SUPER + I", hl.dsp.exec_cmd("idea"))
hl.bind("SUPER + P", hl.dsp.exec_cmd("pycharm"))
hl.bind("SUPER + W + S", hl.dsp.exec_cmd("webstorm"))

-- Browsing
hl.bind("SUPER + B", hl.dsp.exec_cmd("brave"))

-- Communication
hl.bind("SUPER + D", hl.dsp.exec_cmd("discord"))
hl.bind("SUPER + W", hl.dsp.exec_cmd("whatsdesk"))

-- System
hl.bind("SUPER + T", hl.dsp.exec_cmd("missioncenter"))
hl.bind("SUPER + A", hl.dsp.exec_cmd("pavucontrol"))
hl.bind("SUPER + E", hl.dsp.exec_cmd("nautilus"))

-- Creative applications
hl.bind("SUPER + O", hl.dsp.exec_cmd("flatpak run com.obsproject.Studio"))
hl.bind("SUPER + B + L", hl.dsp.exec_cmd("blender"))
hl.bind("SUPER + D + R", hl.dsp.exec_cmd("davinci-resolve"))

-- Gaming
hl.bind("SUPER + S", hl.dsp.exec_cmd("steam"))
hl.bind("SUPER + R + B", hl.dsp.exec_cmd("flatpak run org.vinegarhq.Sober"))
hl.bind("SUPER + R + S", hl.dsp.exec_cmd("flatpak run org.vinegarhq.Vinegar"))
hl.bind("SUPER + C + F", hl.dsp.exec_cmd("curseforge"))

-- Other
hl.bind("SUPER + E + S", hl.dsp.exec_cmd("concat"))
hl.bind("SUPER + PERIOD", hl.dsp.exec_cmd("flatpak run com.tomjwatson.Emote"))
hl.bind("SUPER + SHIFT + S", hl.dsp.exec_cmd("flameshot gui"))

-- Application launcher
hl.bind("SUPER + R", hl.dsp.exec_cmd("hyprlauncher"))


-- =========================================================
-- WINDOW RULES
-- =========================================================

-- Kitty: prevent accidental fullscreen
hl.window_rule({
    name = "kitty-no-fullscreen",
    match = {
        class = "^kitty$"
    },
    fullscreen = false,
    fullscreen_state = "0 0",
    suppress_event = "fullscreen maximize"
})

-- Emote: floating emoji picker
hl.window_rule({
    name = "emote-floating",
    match = {
        class = "com.tomjwatson.Emote"
    },
    float = true,
    center = true
})


-- =========================================================
-- APPEARANCE | SYNTHWAVE PURPLE
-- =========================================================

hl.config({
    general = {
        border_size = 2,

        -- Electric violet active border
        ["col.active_border"] = "rgba(8455EBFF)",

        -- Muted purple inactive border
        ["col.inactive_border"] = "rgba(302442CC)",

        -- Window spacing
        gaps_in = 5,
        gaps_out = 12
    },

    cursor = {
    enable_hyprcursor = false,
    },

    decoration = {
        rounding = 5,

        active_opacity = 1.0,
        inactive_opacity = 0.94,

        shadow = {
            enabled = false
        }
    }
})


-- =========================================================
-- AUTOSTART
-- =========================================================

-- autostart

hl.on("hyprland.start", function()
    hl.exec_cmd("swaybg -i /mnt/SecondDrive/Wallpapers/HyprlandRiceWallpaper.png -m fill")
    hl.exec_cmd("eww daemon; eww open bar")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-theme 'LyraR-cursors'")
    hl.exec_cmd("gsettings set org.gnome.desktop.interface cursor-size 24")
end)