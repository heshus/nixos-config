local mod = "SUPER"
local mod_ = mod .. " + "
local mod_shift_ = mod .. " + SHIFT + "
local mod_ctrl_ = mod .. " + CTRL + "

-- Bind flags ----------------------------------------------------------------
-- repeating: action repeats while the key is held
-- locked:    bind also works on the lock screen

local rep = { repeating = true }
local locked = { locked = true }
local media = { repeating = true, locked = true }

-- Helpers -------------------------------------------------------------------

-- Binds the same action to several keys: bind_keys(prefix, { "H", "LEFT" }, action, opts)
local function bind_keys(prefix, keys, action, opts)
	for _, key in ipairs(keys) do
		hl.bind(prefix .. key, action, opts)
	end
end

local function exec(cmd)
	return hl.dsp.exec_cmd(cmd)
end

-- Layout helpers ------------------------------------------------------------

local function is_scrolling()
	local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()

	return workspace and workspace.tiled_layout == "scrolling"
end

-- Runs a scrolling-layout message only on scrolling workspaces,
-- so these binds do nothing (instead of erroring) on dwindle workspaces.
local function scrolling_msg(msg)
	return function()
		if is_scrolling() then
			hl.dispatch(hl.dsp.layout(msg))
		end
	end
end

-- direction: "l" or "r"
local function focus_horizontal(direction)
	if is_scrolling() then
		hl.dispatch(hl.dsp.layout("focus " .. direction))
	else
		hl.dispatch(hl.dsp.focus({ direction = direction }))
	end
end

-- direction: "l" or "r"
-- scrolling: swap the column with its neighbour (niri: move-column-left/right)
-- dwindle:   move the window in that direction
local function move_column(direction)
	if is_scrolling() then
		hl.dispatch(hl.dsp.layout("swapcol " .. direction))
	else
		hl.dispatch(hl.dsp.window.move({ direction = direction }))
	end
end

-- Applications --------------------------------------------------------------
-- foot is started per window (no server), so each window reads the current theme.

bind_keys(mod_, { "RETURN", "T" }, exec("foot"))
bind_keys(mod_shift_, { "RETURN", "T" }, exec("foot --app-id=floating-term"))
hl.bind(mod_ .. "B", exec("firefox"))
hl.bind(mod_ .. "E", exec("luciole"))

local btop = exec("foot --app-id=floating-term -e btop")
hl.bind("CTRL + ALT + Delete", btop)
hl.bind(mod_shift_ .. "B", btop)

-- Window management ---------------------------------------------------------

hl.bind(mod_ .. "Q", hl.dsp.window.close())
hl.bind(mod_ .. "W", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mod_ .. "F", hl.dsp.window.fullscreen())
hl.bind(mod_ .. "D", hl.dsp.window.fullscreen({ mode = "maximized" }))

-- Minimized windows live in the "minimized" special workspace (see hyprbars.lua).
-- SUPER + S:         show / hide the minimized workspace
-- SUPER + SHIFT + S: toggle the focused window: minimized <-> current workspace

local function toggle_minimize_window()
	local special = hl.get_active_special_workspace()

	if special and special.name == "special:minimized" then
		-- Restore the window to the current workspace.
		hl.dispatch(hl.dsp.window.move({ workspace = "e+0" }))
	else
		-- Move the window to the hidden workspace.
		hl.dispatch(hl.dsp.window.move({ workspace = "special:minimized" }))
	end
end

hl.bind(mod_ .. "S", hl.dsp.workspace.toggle_special("minimized"))
hl.bind(mod_shift_ .. "S", toggle_minimize_window)

-- Spotify scratchpad --------------------------------------------------------
-- SUPER + M: show / hide the "spotify" special workspace
-- (window and workspace rules live in windowrules.lua).

hl.bind(mod_ .. "M", hl.dsp.workspace.toggle_special("spotify"))

-- Focus / move --------------------------------------------------------------
-- Horizontal axis goes through the layout-aware helpers (scrolling vs dwindle).

local left_keys = { "H", "LEFT" }
local right_keys = { "L", "RIGHT" }
local up_keys = { "K", "UP" }
local down_keys = { "J", "DOWN" }

local function bind_horizontal(keys, direction)
	bind_keys(mod_, keys, function()
		focus_horizontal(direction)
	end, rep)

	bind_keys(mod_shift_, keys, function()
		move_column(direction)
	end, rep)
end

local function bind_vertical(keys, direction)
	bind_keys(mod_, keys, hl.dsp.focus({ direction = direction }), rep)
	bind_keys(mod_shift_, keys, hl.dsp.window.move({ direction = direction }), rep)
end

bind_horizontal(left_keys, "l")
bind_horizontal(right_keys, "r")
bind_vertical(up_keys, "u")
bind_vertical(down_keys, "d")

-- Workspaces ----------------------------------------------------------------

for i = 1, 9 do
	hl.bind(mod_ .. i, hl.dsp.focus({ workspace = i }))
	hl.bind(mod_shift_ .. i, hl.dsp.window.move({ workspace = i }))
end

-- Relative workspace navigation, including empty workspaces.
bind_keys(mod_, { "I", "Page_Up" }, hl.dsp.focus({ workspace = "r-1" }), rep)
bind_keys(mod_, { "U", "Page_Down" }, hl.dsp.focus({ workspace = "r+1" }), rep)

-- Move the active window to the previous / next workspace (niri: Mod+Ctrl+Up/Down/I/U).
bind_keys(mod_ctrl_, { "UP", "I" }, hl.dsp.window.move({ workspace = "r-1" }), rep)
bind_keys(mod_ctrl_, { "DOWN", "U" }, hl.dsp.window.move({ workspace = "r+1" }), rep)

-- Column sizing and arrangement (scrolling layout only) ---------------------

hl.bind(mod_ .. "bracketleft", scrolling_msg("consume_or_expel prev"))
hl.bind(mod_ .. "bracketright", scrolling_msg("consume_or_expel next"))
hl.bind(mod_ .. "C", scrolling_msg("center"))
hl.bind(mod_ctrl_ .. "F", scrolling_msg("fit expand"))
hl.bind(mod_ .. "equal", scrolling_msg("colresize +0.1"), rep)
hl.bind(mod_ .. "minus", scrolling_msg("colresize -0.1"), rep)
hl.bind(mod_ .. "R", scrolling_msg("colresize +conf"))

-- Note: promote moves a window into its own column; it is NOT niri's tabbed mode.
hl.bind(mod_ .. "period", scrolling_msg("promote"))

-- Noctalia controls ---------------------------------------------------------

hl.bind("XF86MonBrightnessUp", exec("noctalia msg brightness-up"), media)
hl.bind("XF86MonBrightnessDown", exec("noctalia msg brightness-down"), media)
hl.bind("XF86AudioRaiseVolume", exec("noctalia msg volume-up"), media)
hl.bind("XF86AudioLowerVolume", exec("noctalia msg volume-down"), media)
hl.bind("XF86AudioMute", exec("noctalia msg volume-mute"), locked)
hl.bind("XF86AudioMicMute", exec("noctalia msg mic-mute"), locked)

hl.bind(mod_ .. "O", exec("noctalia msg panel-toggle control-center"))
hl.bind(mod_shift_ .. "O", exec("noctalia msg panel-toggle session"))
hl.bind(mod .. " + ALT + L", exec("noctalia msg session lock"))
hl.bind(mod_ .. "comma", exec("noctalia msg settings-toggle"))
hl.bind(mod_ .. "N", exec("noctalia msg panel-toggle control-center notifications"))
hl.bind(mod_ .. "V", exec("noctalia msg panel-toggle clipboard"))
hl.bind(mod_ .. "Y", exec("noctalia msg panel-toggle wallpaper"))
hl.bind(mod_shift_ .. "Y", exec("noctalia msg panel-toggle tadomika_ari/w-engine:w-engine-panel"))
hl.bind(mod_ .. "A", exec("noctalia msg panel-toggle launcher"))

hl.bind("XF86AudioPlay", exec("noctalia msg media toggle"), locked)
hl.bind("XF86AudioNext", exec("playerctl next"), locked)
hl.bind("XF86AudioPrev", exec("playerctl previous"), locked)

-- Window switcher (Alt + Tab) ----------------------------------------------

hl.bind("ALT + Tab", exec("noctalia msg window-switcher hold"))
hl.bind("ALT + SHIFT + Tab", exec("noctalia msg window-switcher hold reverse"))

-- Screenshots ----------------------------------------------------------------

hl.bind("Print", exec("noctalia msg screenshot-region"))
hl.bind("ALT + Print", exec("noctalia msg screenshot-window"))
hl.bind("CTRL + Print", exec("noctalia msg screenshot-fullscreen"))
hl.bind("XF86Launch1", exec("noctalia msg screenshot-region"))

-- Turn monitors off; keyboard/mouse activity wakes them again.
-- A short timer is recommended by the wiki so the key release does not wake it instantly.

hl.bind(mod_shift_ .. "P", function()
	hl.timer(function()
		hl.dispatch(hl.dsp.dpms({ action = "disable" }))
	end, { timeout = 500, type = "oneshot" })
end)

-- Miscellaneous -------------------------------------------------------------

-- Exits Hyprland without confirmation, so it sits on a deliberately awkward combo.
-- The session panel (SUPER + SHIFT + O) is the normal way to log out.
hl.bind(mod .. " + CTRL + SHIFT + E", hl.dsp.exit())

-- Move and resize windows from anywhere with Super + mouse.
hl.bind("SUPER + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind("SUPER + mouse:273", hl.dsp.window.resize(), { mouse = true })
