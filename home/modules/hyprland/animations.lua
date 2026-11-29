
-- Motion curves -------------------------------------------------------------

-- Fast response, smooth landing.
hl.curve("smooth", {
    type = "bezier",
    points = { { 0.22, 1.0 }, { 0.36, 1.0 } },
})

-- Snappy entrance and transitions.
hl.curve("snappy", {
    type = "bezier",
    points = { { 0.16, 1.0 }, { 0.3, 1.0 } },
})

-- Constant speed for continuous animations.
hl.curve("linear", {
    type = "bezier",
    points = { { 0.0, 0.0 }, { 1.0, 1.0 } },
})


-- Global --------------------------------------------------------------------

hl.animation({
    leaf = "global",
    enabled = true,
    speed = 5,
    bezier = "smooth",
})


-- Windows -------------------------------------------------------------------

hl.animation({
    leaf = "windowsIn",
    enabled = true,
    speed = 5,
    bezier = "snappy",
    style = "popin 85%",
})

hl.animation({
    leaf = "windowsOut",
    enabled = true,
    speed = 5,
    bezier = "smooth",
    style = "popin 85%",
})

hl.animation({
    leaf = "windowsMove",
    enabled = true,
    speed = 5,
    bezier = "smooth",
})


-- Workspaces ----------------------------------------------------------------

hl.animation({
    leaf = "workspaces",
    enabled = true,
    speed = 5,
    bezier = "snappy",
    style = "slidefadevert 18%",
})


-- UI ------------------------------------------------------------------------

hl.animation({
    leaf = "fade",
    enabled = true,
    speed = 6,
    bezier = "smooth",
})

hl.animation({
    leaf = "border",
    enabled = true,
    speed = 8,
    bezier = "snappy",
})

hl.animation({
    leaf = "borderangle",
    enabled = true,
    speed = 40,
    bezier = "linear",
    style = "loop",
})


-- Layer surfaces ------------------------------------------------------------

hl.animation({
    leaf = "layers",
    enabled = false,
})
