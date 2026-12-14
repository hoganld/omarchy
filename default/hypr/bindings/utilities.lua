local keyboard = require("default.hypr.keyboard")

o.bind("CMD + SPACE", "Omarchy menu", { menu = "root" })
o.bind("CMD + ALT + SPACE", "Apps", { ipc = "omarchy.dock.apps" })
o.bind("CMD + CTRL + J", "Emojis", { panel = "omarchy.emojis" })
o.bind("CMD + CTRL + C", "Capture menu", { menu = "capture" })
o.bind("CMD + CTRL + O", "Toggle menu", { menu = "toggle" })
o.bind("CMD + CTRL + H", "Hardware menu", { menu = "hardware" })
o.bind("CMD + SHIFT + code:201", "Omarchy menu", { menu = "root" })
o.bind("CMD + ESCAPE", "System menu", { menu = "system" })
o.bind("XF86PowerOff", "Power menu", { menu = "system" }, { locked = true })
o.bind("CMD + K", "Keybindings", { menu = "learn.keybindings" })
o.bind("CMD + ALT + K", "Tmux keybindings", "omarchy-menu-tmux-keybindings")
o.bind_toggle("CMD + SHIFT + SPACE", "Toggle top bar", "bar")
o.bind("CMD + CTRL + SPACE", "Background switcher", { menu = "background" })
o.bind("CMD + CTRL + W", "Background switcher", { menu = "background" })
o.bind("CMD + SHIFT + CTRL + SPACE", "Theme menu", { menu = "theme" })
o.bind("CMD + CTRL + T", "Theme menu", { menu = "theme" })
o.bind("CMD + BACKSPACE", "Toggle transparency on a window", "omarchy-hyprland-window-transparency-toggle")
o.bind("CMD + SHIFT + BACKSPACE", "Toggle window gaps", "omarchy-hyprland-window-gaps-toggle")
o.bind("CMD + CTRL + BACKSPACE", "Toggle single-window square aspect", "omarchy-hyprland-window-single-square-aspect-toggle")
o.bind_toggle("CMD + CTRL + ALT + F", "Toggle full screen desktop", "fullscreen-desktop")

-- xkbcommon names the comma keysym "comma"; the upper-case "COMMA" does not match.
o.bind("CMD + comma", "Dismiss, invoke, or focus last notification", { ipc = "notifications.act" })
o.bind("CMD + SHIFT + comma", "Dismiss all notifications", { ipc = "notifications.dismissAll" })
o.bind("CMD + CTRL + comma", "Control notifications with the keyboard", { ipc = "notifications.keyboard" })
o.bind("CMD + ALT + comma", "Dismiss last notification", { ipc = "notifications.dismissOne" })
o.bind("CMD + SHIFT + ALT + comma", "Open notification history", { ipc = "notifications.showHistory" })
o.bind("CMD + CTRL + ALT + comma", "Toggle silencing notifications", { ipc = "notifications.toggleDnd" })

o.bind_toggle("CMD + CTRL + I", "Toggle locking on idle", "idle")
o.bind("CMD + CTRL + Delete", "Toggle laptop display", "omarchy-hyprland-monitor-internal toggle")
o.bind("CMD + CTRL + ALT + Delete", "Toggle laptop display mirroring", "omarchy-hyprland-monitor-internal-mirror toggle")
o.bind("switch:on:Lid Switch", nil, "omarchy-system-lid-close", { locked = true })
o.bind("switch:off:Lid Switch", nil, "omarchy-system-lid-open", { locked = true })
-- Apple Silicon reports its lid through the SMC, under its own switch name.
o.bind("switch:on:Apple SMC power/lid events", nil, "omarchy-system-lid-close", { locked = true })
o.bind("switch:off:Apple SMC power/lid events", nil, "omarchy-system-lid-open", { locked = true })
-- ChromeOS EC laptops (Googlebooks, Chromebooks) report their lid through cros_ec_buttons.
o.bind("switch:on:cros_ec_buttons", nil, "omarchy-system-lid-close", { locked = true })
o.bind("switch:off:cros_ec_buttons", nil, "omarchy-system-lid-open", { locked = true })
-- Device-tree laptops (Snapdragon X Elite and kin) report their lid through gpio-keys.
o.bind("switch:on:gpio-keys", nil, "omarchy-system-lid-close", { locked = true })
o.bind("switch:off:gpio-keys", nil, "omarchy-system-lid-open", { locked = true })

o.bind("PRINT", "Screenshot", "omarchy-capture-screenshot")
o.bind("CMD + CTRL + ALT + C", "Screenshot", "omarchy-capture-screenshot")
o.bind("CMD + SHIFT + CTRL + ALT + C", "Screenrecording with no audio", "omarchy-capture-screenrecording")
o.bind("ALT + PRINT", "Screenrecording", "omarchy-capture-screenrecording --stop-recording || omarchy-menu toggle trigger.capture.screenrecord")
o.bind("CMD + ALT + code:34", "Make webcam overlay smaller", "omarchy-capture-webcam-resize smaller")
o.bind("CMD + ALT + code:35", "Make webcam overlay larger", "omarchy-capture-webcam-resize larger")
o.bind("CMD + PRINT", "Color picker", "pkill hyprpicker || hyprpicker -a")
o.bind("CMD + CTRL + PRINT", "Extract text (OCR) from screenshot", "omarchy-capture-text")

-- Keyboard control for the slurp region picker (see omarchy-capture-region).
-- The binds are enabled exactly as long as a selection layer is on screen
-- (slurp opens one per monitor), so they cannot leak or get stuck.
-- They are disabled rather than unbound, since Hyprland's unbind() removes every
-- bind on the chord, the user's own included. Without descriptions, the
-- keybindings menu leaves them out.
local selection_layers = 0
local selection_keys = {
  ["RETURN"] = "--take-window",
  ["CTRL + RETURN"] = "--take-fullscreen",
  ["TAB"] = "--select-window next",
  ["CTRL + TAB"] = "--select-window prev",
  ["LEFT"] = "--select-window left",
  ["RIGHT"] = "--select-window right",
  ["UP"] = "--select-window up",
  ["DOWN"] = "--select-window down",
}
local selection_binds = {}

-- Any unbind of the chord expires the handle, and Hyprland 0.56 dereferences an
-- expired handle in every method but tostring().
local function selection_bind_alive(keybind)
  return keybind ~= nil and tostring(keybind) ~= "HL.Keybind(expired)"
end

hl.on("layer.opened", function(layer)
  if layer.namespace == "selection" then
    selection_layers = selection_layers + 1
    if selection_layers == 1 then
      for keys, mode in pairs(selection_keys) do
        if not selection_bind_alive(selection_binds[keys]) then
          selection_binds[keys] = hl.bind(keys, hl.dsp.exec_cmd("omarchy-capture-region " .. mode))
        end
        selection_binds[keys]:set_enabled(true)
      end
    end
  end
end)

hl.on("layer.closed", function(layer)
  if layer.namespace == "selection" and selection_layers > 0 then
    selection_layers = selection_layers - 1
    if selection_layers == 0 then
      for _, keybind in pairs(selection_binds) do
        if selection_bind_alive(keybind) then
          keybind:set_enabled(false)
        end
      end
    end
  end
end)

o.bind("CMD + CTRL + S", "Share", { menu = "share" })

o.bind("CMD + CTRL + " .. keyboard.key("PERIOD"), "Transcode", "omarchy-transcode")

o.bind("CMD + CTRL + R", "Set reminder", { menu = "reminder-set" })
o.bind("CMD + CTRL + ALT + R", "Show reminders", "omarchy-reminder show")
o.bind("CMD + SHIFT + CTRL + R", "Clear reminders", "omarchy-reminder clear")

o.bind("CMD + CTRL + ALT + T", "Show time", "omarchy-notification-time")
o.bind("CMD + CTRL + ALT + B", "Show battery remaining", "omarchy-notification-battery")
o.bind("CMD + CTRL + ALT + W", "Toggle weather", "omarchy-notification-weather")

o.bind("CMD + CTRL + A", "Audio", { panel = "omarchy.audio" })
o.bind("CMD + CTRL + B", "Bluetooth", { panel = "omarchy.bluetooth" })
o.bind("CMD + CTRL + D", "Display", { panel = "omarchy.monitor" })
o.bind("CMD + CTRL + ALT + D", "Calendar", { panel = "omarchy.clock" })
o.bind("CMD + CTRL + ALT + E", "World clock", { panel = "omarchy.elsewhen" })
o.bind("CMD + CTRL + N", "Network", { panel = "omarchy.network" })
o.bind("CMD + CTRL + P", "Power", { panel = "omarchy.power" })
o.bind("CMD + SHIFT + T", "Activity", { tui = "btop" })

-- The letters above name a panel; the numbers count them. 1 is the leftmost
-- panel in the bar's right section, and a widget with no panel of its own (the
-- tray) is not counted, so the number matches the icon a user would point at.
-- A bar with fewer panels than this leaves the tail of the range doing nothing.
for panel = 1, 9 do
  o.bind(
    "CMD + CTRL + code:" .. tostring(panel + 9),
    "Bar panel " .. panel,
    { panel_at = "right:" .. panel }
  )
end

-- F-row shortcuts
o.bind("F13", "Activity", { tui = "btop" })
o.bind("F14", "Network", { panel = "omarchy.network" })
o.bind("F15", "Bluetooth", { panel = "omarchy.bluetooth" })
o.bind("F16", "Audio", { panel = "omarchy.audio" })
o.bind("F17", "Theme menu", { menu = "theme" })
o.bind("F18", "Toggle night light", "omarchy-toggle-nightlight")

-- Pause is the lock key
o.bind("PAUSE", "Toggle idle timer", "omarchy-toggle-idle")
o.bind("CMD + PAUSE", "Lock screen", "omarchy-system-lock")

o.bind("CMD + CTRL + Z", "Zoom in", function()
  local zoom = hl.get_config("cursor.zoom_factor") or 1
  hl.config({ cursor = { zoom_factor = zoom + 1 } })
end)

o.bind("CMD + CTRL + ALT + Z", "Reset zoom", function()
  hl.config({ cursor = { zoom_factor = 1 } })
end)

o.bind("CMD + CTRL + L", "Lock system", "omarchy-system-lock")
