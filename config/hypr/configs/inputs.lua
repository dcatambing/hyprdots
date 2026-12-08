-- =========================================
-- INPUT & DEVICE CONFIGURATION
-- =========================================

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

-- =========================================
-- TRACKPAD GESTURES
-- =========================================

-- Three-Finger Horizontal Workspace Switching
hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
})

-- =========================================
-- PER-DEVICE CONFIGURATION
-- =========================================

-- Gaming / External Mouse
hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})
