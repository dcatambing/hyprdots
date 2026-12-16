-- =========================================
-- MONITOR CONFIGURATION
-- =========================================

-- ---------- EDIT THESE ----------
local laptop_mode   = "1920x1200@60"
local external_mode = "3440x1440@100"
local scale         = 1
local lid_switch    = "Lid Switch"
local keep_laptop_on_if_alone = true
-- ---------- END OF SETTINGS ----------

local laptop_name = "eDP-1"

local function is_internal(name)
    return name:match("^eDP") or name:match("^LVDS") or name:match("^DSI")
end

local function run(cmd)
    local f = io.popen(cmd .. " 2>/dev/null")
    if not f then return "" end
    local out = f:read("*a") or ""
    f:close()
    return out
end

-- 1) kernel lid state, 2) logind fallback, 3) assume open (safe default)
local function lid_is_closed()
    local proc = run("cat /proc/acpi/button/lid/*/state")
    if proc:find("closed") then return true end
    if proc:find("open") then return false end

    local logind = run("busctl get-property org.freedesktop.login1 /org/freedesktop/login1 org.freedesktop.login1.Manager LidClosed")
    return logind:find("true") ~= nil
end

local function apply_unsafe()
    local externals = {}
    for _, m in ipairs(hl.get_monitors()) do
        if is_internal(m.name) then
            laptop_name = m.name
        else
            externals[#externals + 1] = m.name
        end
    end

    for _, name in ipairs(externals) do
        hl.monitor({ output = name, mode = external_mode, position = "auto", scale = scale })
    end

    local disable_laptop = lid_is_closed() and (#externals > 0 or not keep_laptop_on_if_alone)
    if disable_laptop then
        hl.monitor({ output = laptop_name, disabled = true })
    else
        hl.monitor({ output = laptop_name, mode = laptop_mode, position = "0x0", scale = scale })
    end
end

-- pcall so a runtime error never breaks the rest of the config
local function apply()
    pcall(apply_unsafe)
end

-- Fallback for anything else
hl.monitor({ output = "", mode = "preferred", position = "auto", scale = scale })

-- Cold boot / reload: read the real lid state immediately
apply()

hl.bind("switch:on:"  .. lid_switch, apply, { locked = true })
hl.bind("switch:off:" .. lid_switch, apply, { locked = true })

hl.on("monitor.added",   apply)   -- dock monitor appearing late
hl.on("monitor.removed", apply)   -- unplugging restores the laptop screen
hl.on("config.reloaded", apply)   -- saving the config no longer re-enables the panel
