-- /* --- Input & Device Configuration --- */

hl.config({

    input = {
        -- Keyboard
        kb_layout = "us",

        -- Mouse Behavior
        follow_mouse = 1,
        sensitivity = 0,

        -- Touchpad
        touchpad = {
            natural_scroll = true,
        },
    },
})

-- /* --- Trackpad Gestures --- */

-- Three-Finger Horizontal Workspace Switching
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

-- /* --- Per-Device Configuration --- */

-- Gaming / External Mouse
hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})
