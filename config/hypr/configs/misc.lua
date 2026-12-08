-- =========================================
-- MISC, DECORATION & RENDER SETTINGS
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

    -- ECOSYSTEM
    ecosystem = {
        no_update_news = true,
        no_donation_nag = true,
    },

    -- MISCELLANEOUS
    misc = {
        -- Window Behavior
        enable_swallow = true,
        focus_on_activate = true,

        -- Mouse & Monitor
        mouse_move_enables_dpms = false,
        mouse_move_focuses_monitor = true,
        animate_manual_resizes = false,
    },

    -- XWAYLAND
    xwayland = {
        force_zero_scaling = true,
    },
})
