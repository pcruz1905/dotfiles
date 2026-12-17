-- Keybindings that follow Windows conventions, so muscle memory carries over.
-- SUPER is the Windows key.

local mainMod = "SUPER"
local noctCall = "noctalia msg "
local launchPrefix = "uwsm app -- " -- if you are not using UWSM, make this empty (e.g. "")

-- Number-row keys are bound by physical keycode so they work on any layout.
-- Digit d -> evdev keycode: 1..9 => 10..18, 0 => 19
local function digitCode(d)
    return "code:" .. (d == 0 and 19 or (9 + d))
end

-- Win+D: hide everything on an empty desktop, press again to come back.
local function toggleDesktop()
    local ws = hl.get_active_workspace()
    if ws and ws.windows > 0 then
        hl.dispatch(hl.dsp.focus({ workspace = "emptynm" }))
    else
        hl.dispatch(hl.dsp.focus({ workspace = "previous" }))
    end
end

-- Alt+Tab: focus the next (or previous) window and bring it to the front.
local function cycleWindows(forward)
    hl.dispatch(hl.dsp.window.cycle_next({ next = forward }))
    hl.dispatch(hl.dsp.window.alter_zorder({ mode = "top" }))
end

-----------------
---- WINDOWS ----
-----------------

hl.bind("ALT + Tab",                 function() cycleWindows(true) end)
hl.bind("ALT + SHIFT + Tab",         function() cycleWindows(false) end)
hl.bind(mainMod .. " + Tab",         hl.dsp.exec_cmd(noctCall .. "window-switcher"))

hl.bind("ALT + F4",                  hl.dsp.window.close())
hl.bind(mainMod .. " + Q",           hl.dsp.window.close())
hl.bind(mainMod .. " + Escape",      hl.dsp.exec_cmd("hyprctl kill"))

hl.bind(mainMod .. " + Up",          hl.dsp.window.fullscreen({ mode = "maximized", action = "set" }))
hl.bind(mainMod .. " + Down",        hl.dsp.window.fullscreen({ mode = "maximized", action = "unset" }))
hl.bind(mainMod .. " + Left",        hl.dsp.window.move({ direction = "l" }))
hl.bind(mainMod .. " + Right",       hl.dsp.window.move({ direction = "r" }))
hl.bind(mainMod .. " + F",           hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + D",           toggleDesktop)

hl.bind(mainMod .. " + ALT + Space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + J",           hl.dsp.layout("togglesplit"))

-- Resize the active window from the keyboard (hold to repeat)
hl.bind(mainMod .. " + ALT + Right", hl.dsp.window.resize({ x = 40,  y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + Left",  hl.dsp.window.resize({ x = -40, y = 0,   relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + Down",  hl.dsp.window.resize({ x = 0,   y = 40,  relative = true }), { repeating = true })
hl.bind(mainMod .. " + ALT + Up",    hl.dsp.window.resize({ x = 0,   y = -40, relative = true }), { repeating = true })

-- Move and resize with the mouse
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag())
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize())

------------------------------------
---- DESKTOPS (virtual desktops) ----
------------------------------------

for i = 1, NUM_WPM do
    local key = i % 10
    hl.bind(mainMod .. " + " .. digitCode(key),           hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. digitCode(key),   hl.dsp.window.move({ workspace = i }))
end

hl.bind(mainMod .. " + CONTROL + Right",  hl.dsp.focus({ workspace = "m+1" }))
hl.bind(mainMod .. " + CONTROL + Left",   hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + CONTROL + D",      hl.dsp.focus({ workspace = "emptynm" }))
hl.bind(mainMod .. " + SHIFT + Right",    hl.dsp.window.move({ workspace = "m+1" }))
hl.bind(mainMod .. " + SHIFT + Left",     hl.dsp.window.move({ workspace = "m-1" }))

-- Scroll through desktops
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "m-1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "m+1" }))

------------------------
---- APPS AND SHELL ----
------------------------

hl.bind(mainMod .. " + S",          hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher"))
hl.bind(mainMod .. " + R",          hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher"))
hl.bind(mainMod .. " + Space",      hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher"))
hl.bind(mainMod .. " + period",     hl.dsp.exec_cmd(noctCall .. "panel-toggle launcher /emo"))

hl.bind(mainMod .. " + Return",     hl.dsp.exec_cmd(launchPrefix .. TERMINAL))
hl.bind(mainMod .. " + E",          hl.dsp.exec_cmd(launchPrefix .. FILE_MANAGER))
hl.bind(mainMod .. " + W",          hl.dsp.exec_cmd(launchPrefix .. BROWSER))
hl.bind(mainMod .. " + T",          hl.dsp.exec_cmd(launchPrefix .. EDITOR))
hl.bind(mainMod .. " + C",          hl.dsp.exec_cmd(launchPrefix .. CALCULATOR))
hl.bind("XF86Calculator",           hl.dsp.exec_cmd(launchPrefix .. CALCULATOR))
hl.bind("CONTROL + SHIFT + Escape", hl.dsp.exec_cmd(launchPrefix .. TERMINAL .. " -e btop"))

hl.bind(mainMod .. " + I",          hl.dsp.exec_cmd(noctCall .. "settings-toggle"))
hl.bind(mainMod .. " + Z",          hl.dsp.exec_cmd(noctCall .. "settings-toggle"))
hl.bind(mainMod .. " + A",          hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center"))
hl.bind(mainMod .. " + X",          hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center"))
hl.bind(mainMod .. " + N",          hl.dsp.exec_cmd(noctCall .. "panel-toggle control-center notifications"))
hl.bind(mainMod .. " + V",          hl.dsp.exec_cmd(noctCall .. "panel-toggle clipboard"))
hl.bind(mainMod .. " + L",          hl.dsp.exec_cmd(noctCall .. "session lock"))
hl.bind("CONTROL + ALT + Delete",   hl.dsp.exec_cmd(noctCall .. "panel-toggle session"))
hl.bind(mainMod .. " + ALT + C",    hl.dsp.exec_cmd(noctCall .. "panel-toggle session"))
hl.bind(mainMod .. " + SHIFT + W",  hl.dsp.exec_cmd(noctCall .. "panel-toggle wallpaper"))

-- Screenshots and colour picker
hl.bind(mainMod .. " + SHIFT + S",  hl.dsp.exec_cmd(noctCall .. "screenshot-region"))
hl.bind("Print",                    hl.dsp.exec_cmd(noctCall .. "screenshot-region"))
hl.bind(mainMod .. " + Print",      hl.dsp.exec_cmd(noctCall .. "screenshot-fullscreen"))
hl.bind(mainMod .. " + P",          hl.dsp.exec_cmd("hyprpicker -a -n"))

-- Magnifier (Win + plus / minus, like Windows)
local function zoomfunction(value)
    local zoomvalue = hl.get_config("cursor:zoom_factor")
    if (zoomvalue + value) > 3.0 then
        hl.config({ cursor = { zoom_factor = 3.0 } })
    elseif (zoomvalue + value) < 1.0 then
        hl.config({ cursor = { zoom_factor = 1.0 } })
    else
        hl.config({ cursor = { zoom_factor = zoomvalue + value } })
    end
end
hl.bind(mainMod .. " + Minus",   function() zoomfunction(-0.3) end, { repeating = true })
hl.bind(mainMod .. " + Plus",    function() zoomfunction(0.3) end,  { repeating = true })
hl.bind(mainMod .. " + code:82", function() zoomfunction(-0.3) end, { repeating = true })
hl.bind(mainMod .. " + code:86", function() zoomfunction(0.3) end,  { repeating = true })

---------------------------
---- HARDWARE CONTROLS ----
---------------------------

hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(noctCall .. "volume-up"),   { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(noctCall .. "volume-down"), { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd(noctCall .. "volume-mute"), { locked = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd(noctCall .. "mic-mute"),    { locked = true })

hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd(noctCall .. "media toggle"),   { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(noctCall .. "media toggle"),   { locked = true })
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd(noctCall .. "media next"),     { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd(noctCall .. "media previous"), { locked = true })

hl.bind("XF86MonBrightnessUp",   hl.dsp.exec_cmd(noctCall .. "brightness-up"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(noctCall .. "brightness-down"), { locked = true, repeating = true })

-- Super + º (PT keyboard, keysym "masculine"): bring Spotify here, press again to hide it
hl.bind(mainMod .. " + masculine",  hl.dsp.exec_cmd("~/.local/bin/spotify-toggle"))
