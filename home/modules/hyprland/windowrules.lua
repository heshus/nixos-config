-- Tiled, full-width windows.
hl.window_rule({
	match = { class = "^(pavucontrol|nm-connection-editor|firefox)$" },
	tile = true,
	scrolling_width = 1.0,
})

-- Steam: по умолчанию всё плавает (popup, меню, диалоги, друзья).
hl.window_rule({
	match = { class = "^steam$" },
	float = true,
})

-- Steam: главное окно тайлится.
hl.window_rule({
	match = { class = "^steam$", title = "^Steam$" },
	tile = true,
	scrolling_width = 1.0,
})

-- Steam: центрируем только именованные диалоги (не popup'ы и не тосты).
hl.window_rule({
	match = { class = "^steam$", title = "negative:^(Steam|notificationtoasts_.*|)$" },
	center = true,
})

-- Steam: Friends List с фиксированным размером (обход бага 5x5).
hl.window_rule({
	match = { class = "^steam$", title = "^Friends List$" },
	size = { 460, 800 },
})

-- Steam: popup'ы и выпадающие меню (пустой title).
hl.window_rule({
	match = { class = "^steam$", title = "^$" },
	stay_focused = true,
	min_size = { 1, 1 },
})

-- Steam: уведомления не забирают фокус.
hl.window_rule({
	match = { class = "^steam$", title = "^notificationtoasts_.*" },
	no_focus = true,
})

-- Small utility windows.
hl.window_rule({
	match = {
		class = "^(floating-term|org\\.kde\\.dolphin|org\\.gnome\\.Nautilus|xdg-desktop-portal)$"
	},
	float = true,
	center = true,
	size = { "(monitor_w*0.5)", "(monitor_h*0.6)" },
})

-- Luciole file manager.
hl.window_rule({
	match = {
		class = "^dev\\.noctalia\\.luciole$",
	},
	float = true,
	center = true,
	size = { "(monitor_w*0.75)", "(monitor_h*0.8)" },
})

-- Firefox Picture-in-Picture.
hl.window_rule({
	match = {
		class = "^firefox$",
		title = "^(Picture-in-Picture|Картинка в картинке)$",
	},
	float = true,
	center = true,
	pin = true,
})

-- Zoom.
hl.window_rule({
	match = { class = "^zoom$" },
	float = true,
	center = true,
})

-- Noctalia settings window.
hl.window_rule({
	match = { class = "^dev\\.noctalia\\.Noctalia$" },
	float = true,
	center = true,
	size = { 1080, 920 },
})

-- Spotify scratchpad (SUPER + M): always lives in special:spotify.
hl.window_rule({
	match = { class = "^spotify$" },
	workspace = "special:spotify",
	float = true,
	center = true,
	size = { "(monitor_w*0.6)", "(monitor_h*0.7)" },
})

-- Spotify scratchpad: launch Spotify when the empty scratchpad is opened.
hl.on("workspace.created", function(ws)
	if ws.name == "special:spotify" and ws.is_empty then
		hl.dispatch(hl.dsp.exec_cmd("spotify"))
	end
end)
