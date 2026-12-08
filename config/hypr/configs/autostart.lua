-- =========================================
-- AUTOSTART
-- =========================================

hl.on("hyprland.start", function()

    -- ESSENTIAL SYSTEM SERVICES
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("systemctl --user import-environment WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
    hl.exec_cmd("dbus-update-activation-environment --systemd --all")
    hl.exec_cmd("systemctl --user import-environment QT_QPA_PLATFORMTHEME")

    -- DESKTOP SHELL
    hl.exec_cmd("noctalia --daemon")

    -- DISPLAY CONFIGURATION
    hl.exec_cmd("shikane")

    -- POLKIT AUTHENTICATION AGENT
    hl.exec_cmd("/usr/lib/polkit-gnome/polkit-gnome-authentication-agent-1")

end)
