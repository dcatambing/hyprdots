-- =========================================================
-- MONITOR CONFIGURATION
-- =========================================================

local CONFIG = {
    laptop_mode   = "1920x1200@60",
    external_mode = "3440x1440@100",
    scale         = 1,

    laptop_name   = "eDP-1",
    lid_switch    = "Lid Switch",

    keep_laptop_on_if_alone = true,
}

-- =========================================================
-- STATE
-- =========================================================

local function read_lid_closed()
    local f = io.popen("cat /proc/acpi/button/lid/*/state 2>/dev/null")
    if not f then return false end
    local out = f:read("*a") or ""
    f:close()
    return out:find("closed") ~= nil
end

local lid_closed = read_lid_closed()
local last_signature = nil

-- =========================================================
-- MONITOR MANAGEMENT
-- =========================================================

local function apply(force)
    local ok, err = pcall(function()
        local externals = {}

        for _, m in ipairs(hl.get_monitors()) do
            if m.name:match("^eDP") then
                CONFIG.laptop_name = m.name
            elseif m.name:match("^DP%-") or m.name:match("^HDMI%-") then
                table.insert(externals, m.name)
            end
        end
        table.sort(externals)

        local disable_laptop = lid_closed
            and (#externals > 0 or not CONFIG.keep_laptop_on_if_alone)

        -- Skip if nothing changed (avoids needless modesets / black flashes)
        local signature = (disable_laptop and "off" or "on") .. "|" .. table.concat(externals, ",")
        if not force and signature == last_signature then return end
        last_signature = signature

        print("[monitors] applying: " .. signature)

        for _, name in ipairs(externals) do
            hl.monitor({
                output   = name,
                mode     = CONFIG.external_mode,
                position = "auto",
                scale    = CONFIG.scale,
            })
        end

        if disable_laptop then
            hl.monitor({ output = CONFIG.laptop_name, disabled = true })
        else
            hl.monitor({
                output   = CONFIG.laptop_name,
                disabled = false,
                mode     = CONFIG.laptop_mode,
                position = "0x0",
                scale    = CONFIG.scale,
            })
        end
    end)

    if not ok then print("[monitors] ERROR: " .. tostring(err)) end
end

-- =========================================================
-- EVENTS
-- =========================================================

apply(true)

hl.bind("switch:on:" .. CONFIG.lid_switch, function()
    lid_closed = true
    print("[monitors] lid closed")
    apply()
end, { locked = true })

hl.bind("switch:off:" .. CONFIG.lid_switch, function()
    lid_closed = false
    print("[monitors] lid opened")
    apply(true)
end, { locked = true })

hl.on("monitor.added",   function() apply() end)
hl.on("monitor.removed", function() apply() end)
hl.on("config.reloaded", function() apply(true) end)
