-- Light/VM-safe decoration (no blur, no shadows)
hl.config({
    decoration = {
        rounding = 0,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        fullscreen_opacity = 1.0,
        shadow = { enabled = false },
        blur = { enabled = false },
    },
})
