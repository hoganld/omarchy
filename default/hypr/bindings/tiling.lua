local keyboard = require("default.hypr.keyboard")

o.bind("CMD + W", "Close window", hl.dsp.window.close())
o.bind("CMD + Q", "Close window", hl.dsp.window.close())
o.bind("CTRL + ALT + DELETE", "Close all windows", "omarchy-hyprland-window-close-all")

o.bind("CMD + J", "Toggle window split", hl.dsp.layout("togglesplit"))
o.bind("CMD + T", "Toggle window floating/tiling", hl.dsp.window.float({ action = "toggle" }))
o.bind("CMD + F", "Full screen", hl.dsp.window.fullscreen({ mode = "fullscreen" }))
o.bind("CMD + CTRL + F", "Tiled full screen", "omarchy-hyprland-window-tiled-fullscreen-toggle")
o.bind("CMD + ALT + F", "Full width", hl.dsp.window.fullscreen({ mode = "maximized" }))
o.bind("CMD + O", "Pop window out (float & pin)", "omarchy-hyprland-window-pop")
o.bind("CMD + ALT + Home", "Save window width", "omarchy-hyprland-window-width save")
o.bind("CMD + Home", "Restore window width", "omarchy-hyprland-window-width restore")
o.bind("CMD + L", "Cycle workspace layout", "omarchy-hyprland-workspace-layout-toggle")
o.bind("SCROLL_LOCK", "Cycle workspace layout", "omarchy-hyprland-workspace-layout-toggle")
o.bind("CMD + ALT + L", "Cycle workspace layout back", "omarchy-hyprland-workspace-layout-toggle back")
o.bind("SHIFT + SCROLL_LOCK", "Cycle workspace layout", "omarchy-hyprland-workspace-layout-toggle")
o.bind("XF86Display", "Cycle workspace layout", "omarchy-hyprland-workspace-layout-toggle")

o.bind("CMD + LEFT", "Focus on left window", hl.dsp.focus({ direction = "l" }))
o.bind("CMD + RIGHT", "Focus on right window", hl.dsp.focus({ direction = "r" }))
o.bind("CMD + UP", "Focus on above window", hl.dsp.focus({ direction = "u" }))
o.bind("CMD + DOWN", "Focus on below window", hl.dsp.focus({ direction = "d" }))

-- Each monitor has workspaces 1-10 of its own; see default/hypr/monitor-workspaces.lua.
for workspace = 1, 10 do
  local key = "code:" .. tostring(workspace + 9)
  o.bind("CMD + " .. key, "Switch to workspace " .. workspace, o.workspaces.focus(workspace))
  o.bind("CMD + SHIFT + " .. key, "Move window to workspace " .. workspace, o.workspaces.move_window(workspace))
  o.bind("CMD + SHIFT + ALT + " .. key, "Move window silently to workspace " .. workspace, o.workspaces.move_window(workspace, false))
end

o.bind("CMD + S", "Toggle scratchpad", hl.dsp.workspace.toggle_special("scratchpad"))
o.bind("CMD + ALT + S", "Move window to scratchpad", hl.dsp.window.move({ workspace = "special:scratchpad", follow = false }))
o.bind("CMD + code:49", "Toggle Quake console", hl.dsp.workspace.toggle_special("qconsole"))
o.bind("CMD + M", "Minimize window to the dock", "omarchy-hyprland-window-minimize")
o.bind("CMD + SHIFT + code:49", "Move window to Quake console", hl.dsp.window.move({ workspace = "special:qconsole", follow = false }))

o.bind("CMD + TAB", "Next workspace", hl.dsp.focus({ workspace = "m+1" }))
o.bind("CMD + SHIFT + TAB", "Previous workspace", hl.dsp.focus({ workspace = "m-1" }))
o.bind("CMD + CTRL + TAB", "Former workspace", hl.dsp.focus({ workspace = "previous_per_monitor" }))

o.bind("CMD + SHIFT + ALT + LEFT", "Move workspace to left monitor", o.workspaces.move_to_monitor("l"))
o.bind("CMD + SHIFT + ALT + RIGHT", "Move workspace to right monitor", o.workspaces.move_to_monitor("r"))
o.bind("CMD + SHIFT + ALT + UP", "Move workspace to up monitor", o.workspaces.move_to_monitor("u"))
o.bind("CMD + SHIFT + ALT + DOWN", "Move workspace to down monitor", o.workspaces.move_to_monitor("d"))

o.bind("CMD + SHIFT + CTRL + LEFT", "Move window to left monitor", o.workspaces.move_window_to_monitor("l"))
o.bind("CMD + SHIFT + CTRL + RIGHT", "Move window to right monitor", o.workspaces.move_window_to_monitor("r"))
o.bind("CMD + SHIFT + CTRL + UP", "Move window to up monitor", o.workspaces.move_window_to_monitor("u"))
o.bind("CMD + SHIFT + CTRL + DOWN", "Move window to down monitor", o.workspaces.move_window_to_monitor("d"))

o.bind("CMD + SHIFT + LEFT", "Swap window to the left", hl.dsp.window.swap({ direction = "l" }))
o.bind("CMD + SHIFT + RIGHT", "Swap window to the right", hl.dsp.window.swap({ direction = "r" }))
o.bind("CMD + SHIFT + UP", "Swap window up", hl.dsp.window.swap({ direction = "u" }))
o.bind("CMD + SHIFT + DOWN", "Swap window down", hl.dsp.window.swap({ direction = "d" }))

-- Going backwards lowers the window it leaves instead of raising the one it lands on: bring_to_top
-- moves the active window to the end of the same list cycle_next walks, so a raise here ping-pongs.
o.bind("ALT + SHIFT + TAB", "Reveal active window on top", hl.dsp.window.alter_zorder({ mode = "bottom" }))
o.bind("ALT + TAB", "Focus on next window", hl.dsp.window.cycle_next())
o.bind("ALT + SHIFT + TAB", "Focus on previous window", hl.dsp.window.cycle_next({ next = false }))
o.bind("ALT + TAB", "Reveal active window on top", hl.dsp.window.bring_to_top())

o.bind("CTRL + ALT + TAB", "Focus on next monitor", hl.dsp.focus({ monitor = "+1" }))
o.bind("CTRL + ALT + SHIFT + TAB", "Focus on previous monitor", hl.dsp.focus({ monitor = "-1" }))

o.bind("CMD + code:20", "Expand window left", hl.dsp.window.resize({ x = -100, y = 0, relative = true }))
o.bind("CMD + code:21", "Shrink window left", hl.dsp.window.resize({ x = 100, y = 0, relative = true }))
o.bind("CMD + SHIFT + code:20", "Shrink window up", hl.dsp.window.resize({ x = 0, y = -100, relative = true }))
o.bind("CMD + SHIFT + code:21", "Expand window down", hl.dsp.window.resize({ x = 0, y = 100, relative = true }))

o.bind("CMD + ALT + code:20", "Expand window left a little", hl.dsp.window.resize({ x = -25, y = 0, relative = true }))
o.bind("CMD + ALT + code:21", "Shrink window left a little", hl.dsp.window.resize({ x = 25, y = 0, relative = true }))
o.bind("CMD + SHIFT + ALT + code:20", "Shrink window up a little", hl.dsp.window.resize({ x = 0, y = -25, relative = true }))
o.bind("CMD + SHIFT + ALT + code:21", "Expand window down a little", hl.dsp.window.resize({ x = 0, y = 25, relative = true }))

o.bind("CMD + CTRL + code:20", "Expand window left a lot", hl.dsp.window.resize({ x = -300, y = 0, relative = true }))
o.bind("CMD + CTRL + code:21", "Shrink window left a lot", hl.dsp.window.resize({ x = 300, y = 0, relative = true }))
o.bind("CMD + CTRL + SHIFT + code:20", "Shrink window up a lot", hl.dsp.window.resize({ x = 0, y = -300, relative = true }))
o.bind("CMD + CTRL + SHIFT + code:21", "Expand window down a lot", hl.dsp.window.resize({ x = 0, y = 300, relative = true }))

o.bind("CMD + mouse_down", "Scroll active workspace forward", hl.dsp.focus({ workspace = "m+1" }))
o.bind("CMD + mouse_up", "Scroll active workspace backward", hl.dsp.focus({ workspace = "m-1" }))

o.bind("CMD + mouse:272", "Move window", hl.dsp.window.drag(), { mouse = true })
o.bind("CMD + mouse:273", "Resize window", hl.dsp.window.resize(), { mouse = true })

o.bind("CMD + G", "Toggle window grouping", hl.dsp.group.toggle())
o.bind("CMD + ALT + G", "Move active window out of group", hl.dsp.window.move({ out_of_group = true }))

o.bind("CMD + ALT + LEFT", "Move window to group on left", hl.dsp.window.move({ into_group = "l" }))
o.bind("CMD + ALT + RIGHT", "Move window to group on right", hl.dsp.window.move({ into_group = "r" }))
o.bind("CMD + ALT + UP", "Move window to group on top", hl.dsp.window.move({ into_group = "u" }))
o.bind("CMD + ALT + DOWN", "Move window to group on bottom", hl.dsp.window.move({ into_group = "d" }))

o.bind("CMD + ALT + TAB", "Next window in group", hl.dsp.group.next())
o.bind("CMD + ALT + SHIFT + TAB", "Previous window in group", hl.dsp.group.prev())

o.bind("CMD + CTRL + LEFT", "Move grouped window focus left", hl.dsp.group.prev())
o.bind("CMD + CTRL + RIGHT", "Move grouped window focus right", hl.dsp.group.next())

o.bind("CMD + ALT + mouse_down", "Next window in group", hl.dsp.group.next())
o.bind("CMD + ALT + mouse_up", "Previous window in group", hl.dsp.group.prev())

for index = 1, 5 do
  o.bind("CMD + ALT + code:" .. tostring(index + 9), "Switch to group window " .. index, hl.dsp.group.active({ index = index }))
end

local slash = keyboard.key("SLASH")
o.bind("CMD + " .. slash, "Monitor scaling up", "omarchy-hyprland-monitor-scaling up")
o.bind("CMD + ALT + " .. slash, "Monitor scaling down", "omarchy-hyprland-monitor-scaling down")
