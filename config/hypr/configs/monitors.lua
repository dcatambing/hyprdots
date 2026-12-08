-- =========================================
-- MONITOR CONFIGURATION
-- =========================================

-- LAPTOP DISPLAY
hl.monitor({
    output = "eDP-1",
    mode = "1920x1200@60",
    position = "0x0",
    scale = 1
})

-- GLOBAL FALLBACK
hl.monitor({
    output = "",
    mode = "preferred",
    position = "auto",
    scale = 1
})
