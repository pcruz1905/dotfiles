-- Motion from the design tokens: quick (100 ms) for anything used many times an
-- hour, regular (250 ms) only for the scratchpad drawer, 0.75 x quick to close.
-- Ease out for things entering or leaving, ease in-out for things already on
-- screen moving, never ease in, no bounce. The focus ring changes at once.
-- Speed is in tenths of a second. Noctalia's surfaces have no_anim
-- (windowrules.lua) and run their own motion ([shell.animation] in Noctalia).

hl.curve("easeOut",   { type = "bezier", points = { {0.25, 1}, {0.5, 1}  } })
hl.curve("easeInOut", { type = "bezier", points = { {0.65, 0}, {0.35, 1} } })

hl.animation({ leaf = "global",              enabled = true, speed = 1,    bezier = "easeOut" })
hl.animation({ leaf = "windowsIn",           enabled = true, speed = 1,    bezier = "easeOut",   style = "popin 97%" })
hl.animation({ leaf = "windowsOut",          enabled = true, speed = 0.75, bezier = "easeOut",   style = "popin 97%" })
hl.animation({ leaf = "windowsMove",         enabled = true, speed = 1,    bezier = "easeInOut" })
hl.animation({ leaf = "fade",                enabled = true, speed = 1,    bezier = "easeOut" })
hl.animation({ leaf = "fadeOut",             enabled = true, speed = 0.75, bezier = "easeOut" })
hl.animation({ leaf = "fadeLayersOut",       enabled = true, speed = 0.75, bezier = "easeOut" })
hl.animation({ leaf = "fadePopupsOut",       enabled = true, speed = 0.75, bezier = "easeOut" })
hl.animation({ leaf = "fadeDim",             enabled = true, speed = 2.5,  bezier = "easeOut" })
hl.animation({ leaf = "layersIn",            enabled = true, speed = 1,    bezier = "easeOut",   style = "fade" })
hl.animation({ leaf = "layersOut",           enabled = true, speed = 0.75, bezier = "easeOut",   style = "fade" })
hl.animation({ leaf = "border",              enabled = false })
hl.animation({ leaf = "borderangle",         enabled = false })
hl.animation({ leaf = "workspaces",          enabled = true, speed = 1,    bezier = "easeOut",   style = "slidefade 10%" })
hl.animation({ leaf = "specialWorkspace",    enabled = true, speed = 2.5,  bezier = "easeOut",   style = "slidevert" })
hl.animation({ leaf = "zoomFactor",          enabled = true, speed = 1,    bezier = "easeOut" })
