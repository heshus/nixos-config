-- Trackpad gestures
-- Hyprland 0.57.2

-- Layout helpers ------------------------------------------------------------

local function is_scrolling()
	local workspace = hl.get_active_special_workspace() or hl.get_active_workspace()
	return workspace and workspace.tiled_layout == "scrolling"
end

local function focus_horizontal(direction)
	if is_scrolling() then
		hl.dispatch(hl.dsp.layout("focus " .. direction))
	else
		hl.dispatch(hl.dsp.focus({ direction = direction }))
	end
end

local function move_column(direction)
	if is_scrolling() then
		hl.dispatch(hl.dsp.layout("swapcol " .. direction))
	else
		hl.dispatch(hl.dsp.window.move({ direction = direction }))
	end
end

-- 3 fingers: workspace navigation ------------------------------------------
-- Native 1:1 gesture. Follows workspace animation direction.

hl.gesture({
	fingers = 3,
	direction = "vertical",
	action = "workspace",
})

-- 3 fingers: focus navigation ----------------------------------------------

hl.gesture({
	fingers = 3,
	direction = "left",
	action = function()
		focus_horizontal("l")
	end,
})

hl.gesture({
	fingers = 3,
	direction = "right",
	action = function()
		focus_horizontal("r")
	end,
})

-- 4 fingers: special workspace ---------------------------------------------
-- Down shows "minimized", up hides it. Each is a no-op in the wrong state.

hl.gesture({
	fingers = 4,
	direction = "up",
	action = function()
		if hl.get_active_special_workspace() then
			hl.dispatch(hl.dsp.workspace.toggle_special("minimized"))
		end
	end,
})

hl.gesture({
	fingers = 4,
	direction = "down",
	action = function()
		if not hl.get_active_special_workspace() then
			hl.dispatch(hl.dsp.workspace.toggle_special("minimized"))
		end
	end,
})

-- 4 fingers: window / column rearrangement ---------------------------------

hl.gesture({
	fingers = 4,
	direction = "left",
	action = function()
		move_column("l")
	end,
})

hl.gesture({
	fingers = 4,
	direction = "right",
	action = function()
		move_column("r")
	end,
})
