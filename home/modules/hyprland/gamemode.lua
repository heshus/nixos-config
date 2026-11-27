
-- Toggles a minimal performance mode.
local function toggle_gamemode()
    local active = (hl.get_config("animations.enabled") == false)

    if active then
        hl.exec_cmd("hyprctl reload")
        return
    end

    hl.config({
        animations = {
            enabled = false,
        },
        decoration = {
            rounding = 0,
            active_opacity = 1.0,
            inactive_opacity = 1.0,
            fullscreen_opacity = 1.0,
            dim_inactive = false,
            shadow = { enabled = false },
            blur = { enabled = false },
            wobble = { enabled = false },
        },

    })

    if hl.plugin.dynamic_cursors then
        hl.config({
            plugin = {
                dynamic_cursors = { enabled = false },
            },
        })
    end
end

hl.bind("SUPER + F1", toggle_gamemode)
