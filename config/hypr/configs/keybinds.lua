-- =========================================
-- KEYBIND CONFIGURATION
-- =========================================

local mainMod = "SUPER"

-- =========================================
-- CORE APPLICATIONS
-- =========================================

-- Terminal
hl.bind(mainMod .. " + T",
    hl.dsp.exec_cmd("kitty"))

-- Application Launcher
hl.bind(mainMod .. " + D",
    hl.dsp.exec_cmd("noctalia msg panel-toggle launcher"))

-- Clipboard
hl.bind(mainMod .. " + F",
    hl.dsp.exec_cmd("noctalia msg panel-toggle clipboard"))

-- Screenshot Region
hl.bind(mainMod .. " + SHIFT + C",
    hl.dsp.exec_cmd("noctalia msg screenshot-region"))

-- =========================================
-- WINDOW MANAGEMENT
-- =========================================

-- Close Window
hl.bind(mainMod .. " + SHIFT + Q",
    hl.dsp.window.close())

-- Toggle Floating
hl.bind(mainMod .. " + V",
    hl.dsp.window.float({ action = "toggle" }))

-- Mouse Drag
hl.bind(mainMod .. " + mouse:272",
    hl.dsp.window.drag(),
    { mouse = true })

-- Mouse Resize
hl.bind(mainMod .. " + mouse:273",
    hl.dsp.window.resize(),
    { mouse = true })

-- =========================================
-- FOCUS MANAGEMENT
-- =========================================

hl.bind(mainMod .. " + LEFT",
    hl.dsp.focus({ direction = "left" }))

hl.bind(mainMod .. " + RIGHT",
    hl.dsp.focus({ direction = "right" }))

hl.bind(mainMod .. " + UP",
    hl.dsp.focus({ direction = "up" }))

hl.bind(mainMod .. " + DOWN",
    hl.dsp.focus({ direction = "down" }))

-- =========================================
-- WINDOW MOVEMENT
-- =========================================

hl.bind(mainMod .. " + SHIFT + LEFT",
    hl.dsp.window.move({ direction = "left" }))

hl.bind(mainMod .. " + SHIFT + RIGHT",
    hl.dsp.window.move({ direction = "right" }))

hl.bind(mainMod .. " + SHIFT + UP",
    hl.dsp.window.move({ direction = "up" }))

hl.bind(mainMod .. " + SHIFT + DOWN",
    hl.dsp.window.move({ direction = "down" }))

-- =========================================
-- WORKSPACE MANAGEMENT (1-10)
-- =========================================

for i = 1, 10 do
    local key = i == 10 and "0" or tostring(i)
    local workspace = tostring(i)

    -- Switch Workspace
    hl.bind(mainMod .. " + " .. key,
        hl.dsp.focus({ workspace = workspace }))

    -- Move Window to Workspace
    hl.bind(mainMod .. " + SHIFT + " .. key,
        hl.dsp.window.move({ workspace = workspace }))
end

-- =========================================
-- SPECIAL WORKSPACE / SCRATCHPAD
-- =========================================

-- Toggle Scratchpad
hl.bind(mainMod .. " + S",
    hl.dsp.workspace.toggle_special("magic"))

-- Move Window to Scratchpad
hl.bind(mainMod .. " + SHIFT + S",
    hl.dsp.window.move({ workspace = "special:magic" }))

-- =========================================
-- SYSTEM & SESSION
-- =========================================

-- Session Menu
hl.bind(mainMod .. " + SHIFT + E",
    hl.dsp.exec_cmd("noctalia msg panel-toggle session"))

-- =========================================
-- AUDIO CONTROLS
-- =========================================

-- Volume Up
hl.bind("XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { repeating = true, locked = true })

-- Volume Down
hl.bind("XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { repeating = true, locked = true })

-- Audio Mute
hl.bind("XF86AudioMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { repeating = true, locked = true })

-- Microphone Mute
hl.bind("XF86AudioMicMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { repeating = true, locked = true })

-- =========================================
-- BRIGHTNESS CONTROLS
-- =========================================

-- Brightness Up
hl.bind("XF86MonBrightnessUp",
    hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"),
    { repeating = true, locked = true })

-- Brightness Down
hl.bind("XF86MonBrightnessDown",
    hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"),
    { repeating = true, locked = true })
