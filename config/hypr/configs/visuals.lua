
-- =========================================
-- STYLING & ANIMATIONS
-- =========================================

hl.config({
    -- DECORATION
    decoration = {
        rounding = 8,

        blur = {
            enabled = true,
            size = 5,
            passes = 2,
        },
    },

    -- GENERAL
    general = {
        border_size = 2,
        gaps_in = 5,
        gaps_out = 8,
        layout = "dwindle",
    },
})

-- =========================================
-- CUSTOM ANIMATION CURVES
-- =========================================

hl.curve("elasticPop", {
    type = "bezier",
    points = {
        { 0.16, 1.00 },
        { 0.30, 1.00 },
    },
})

hl.curve("heavyGlide", {
    type = "bezier",
    points = {
        { 0.20, 0.00 },
        { 0.20, 1.00 },
    },
})

hl.curve("hyperSnap", {
    type = "bezier",
    points = {
        { 0.12, 0.00 },
        { 0.25, 1.00 },
    },
})

hl.curve("linear", {
    type = "bezier",
    points = {
        { 0.00, 0.00 },
        { 1.00, 1.00 },
    },
})

-- =========================================
-- WINDOW ANIMATIONS
-- =========================================

hl.animation({
    leaf = "windows",
    enabled = true,
    speed = 1,
    bezier = "hyperSnap",
})

-- OPENING
hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 2,
    bezier = "elasticPop",
    style = "popin 90%",
})

-- CLOSING
hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 1,
    bezier = "hyperSnap",
    style = "popin 90%",
})

-- WINDOW MOVEMENT
hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 2,
    bezier = "heavyGlide",
    style = "slide",
})

-- =========================================
-- BORDERS & FADES
-- =========================================

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 1,
    bezier = "linear",
})

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 2,
    bezier = "hyperSnap",
})

-- =========================================
-- WORKSPACES
-- =========================================

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 2,
    bezier = "heavyGlide",
    style = "slidevert",
})

-- =========================================
-- SPECIAL WORKSPACE
-- =========================================

hl.animation({
    leaf = "specialWorkspace",
    enabled = true,
    speed = 2,
    bezier = "elasticPop",
    style = "fade",
})
