-- Look and feel: Dracula borders, solid windows, light blur for the shell only.
-- Shape comes from the design tokens: an 8 px rhythm between every surface and
-- the screen edge, 12 px corners for panels, a 2 px focus ring, and a shadow only
-- on windows that float (tiled windows are flat, see windowrules.lua).

hl.config({
    general = {
        gaps_in = 4,
        gaps_out = 8,
        border_size = 2,
        allow_tearing = true,
        extend_border_grab_area = 10,
        resize_on_border = true,
        col = {
            active_border = {
                colors = { DRACULA_PURPLE, DRACULA_PINK },
                angle = 45,
            },
            inactive_border = DRACULA_CURRENT,
        },
    },
    group = {
        col = {
            border_active = DRACULA_PURPLE,
            border_inactive = DRACULA_CURRENT,
            border_locked_active = DRACULA_PINK,
            border_locked_inactive = DRACULA_CURRENT,
        },
        groupbar = {
            col = {
                active = DRACULA_PURPLE,
                inactive = DRACULA_CURRENT,
                locked_active = DRACULA_PINK,
                locked_inactive = DRACULA_CURRENT,
            },
        },
    },
    decoration = {
        dim_special = 0.3,
        rounding = 12,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        fullscreen_opacity = 1.0,
        shadow = {
            enabled = true,
            range = 32,
            render_power = 3,
            offset = { 0, 16 },
            color = "rgba(00000080)",
        },
        blur = {
            enabled = true,
            size = 6,
            passes = 2,
            new_optimizations = true,
            xray = true,
            special = false,
            popups = false,
        },
    },
})
