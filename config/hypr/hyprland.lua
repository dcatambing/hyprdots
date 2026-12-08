-- =========================================
-- HYPRLAND MAIN CONFIGURATION
-- =========================================

-- 01. THEME & COLOR PALETTE
require("noctalia").apply_theme()

-- 02. CORE SYSTEM SETTINGS
require("configs/env")
require("configs/monitors")

-- 03. UI & VISUAL CONFIGURATION
require("configs/styling")
require("configs/misc")

-- 04. INPUTS & KEYBINDS
require("configs/inputs")
require("configs/keybinds")

-- 05. WINDOW MANAGEMENT
require("configs/workplace")

-- 06. AUTOSTART
require("configs/autostart")
