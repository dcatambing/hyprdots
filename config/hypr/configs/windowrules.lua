-- =========================================
-- WINDOW & WORKSPACE RULES
-- =========================================

-- =========================================
-- Universal rules
-- =========================================

-- Prevent applications from triggering maximize events.
hl.window_rule({
    name = "suppress-maximize",
    match = {
        class = ".*",
    },
    suppress_event = "maximize",
})

-- Prevent unwanted focus from empty XWayland windows.
hl.window_rule({
    name = "ignore-empty-xwayland",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },
    no_focus = true,
})

-- Make all application windows float, centered, and use a default size
hl.window_rule({
    name = "default-floating-windows",
    match = {
        class = ".*",
    },
    float = true,
    size = { 900, 700 },
    center = true,
})

-- =========================================
-- Firefox
-- =========================================

-- Disable blur and shadows.
hl.window_rule({
    name = "firefox-appearance",
    match = {
        class = "^(firefox)$",
    },
    no_blur = true,
    no_shadow = true,
})

-- Picture-in-Picture.
hl.window_rule({
    name = "firefox-picture-in-picture",
    match = {
        title = "^(Picture%-in%-Picture)$",
    },
    float = true,
    pin = true,
    move = { "monitor_w * 0.67", "monitor_h * 0.67" },
    size = { "monitor_w * 0.33", "monitor_h * 0.33" },
})

-- Firefox Library / History.
hl.window_rule({
    name = "firefox-library",
    match = {
        class = "^firefox$",
        title = "^Library$",
    },
    float = true,
    center = true,
})

-- Firefox Developer Tools.
hl.window_rule({
    name = "firefox-devtools",
    match = {
        class = "^firefox$",
        title = ".*Developer Tools.*",
    },
    float = true,
})


-- =========================================
-- Media applications
-- =========================================

-- Image viewer.
hl.window_rule({
    name = "imv-floating",
    match = {
        class = "^imv$",
    },
    float = true,
    center = true,
})

-- MPV.
hl.window_rule({
    name = "mpv-floating",
    match = {
        class = "^mpv$",
    },
    float = true,
    center = true,
    idle_inhibit = "focus",
})


-- =========================================
-- File dialogs
-- =========================================

-- GTK file picker portal.
hl.window_rule({
    name = "gtk-file-picker",
    match = {
        class = "^xdg-desktop-portal-gtk$",
    },
    float = true,
    center = true,
    size = { 950, 700 },
})
