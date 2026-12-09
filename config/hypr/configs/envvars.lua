-- =========================================
-- ENVIRONMENT VARIABLES
-- =========================================

-- WAYLAND & DESKTOP INTEGRATION
hl.env("XDG_CURRENT_DESKTOP", "Hyprland")
hl.env("XDG_SESSION_TYPE", "wayland")
hl.env("XDG_SESSION_DESKTOP", "Hyprland")

-- =========================================
-- TOOLKIT BACKENDS
-- =========================================

hl.env("GDK_BACKEND", "wayland,x11,*")
hl.env("QT_QPA_PLATFORM", "wayland;xcb")
hl.env("SDL_VIDEODRIVER", "wayland")
hl.env("CLUTTER_BACKEND", "wayland")
hl.env("OZONE_PLATFORM", "wayland")
hl.env("ELECTRON_OZONE_PLATFORM_HINT", "auto")

-- =========================================
-- NVIDIA HARDWARE ACCELERATION
-- =========================================

hl.env("GBM_BACKEND", "nvidia-drm")
hl.env("__GLX_VENDOR_LIBRARY_NAME", "nvidia")
hl.env("LIBVA_DRIVER_NAME", "nvidia")

-- =========================================
-- BROWSER & APPLICATIONS
-- =========================================

hl.env("MOZ_ENABLE_WAYLAND", "1")

-- =========================================
-- CURSOR CONFIGURATION
-- =========================================

hl.config({
    cursor = {
        no_hardware_cursors = false,
    }
})
