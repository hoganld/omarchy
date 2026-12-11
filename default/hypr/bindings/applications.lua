local keyboard = require("default.hypr.keyboard")

-- Essential application bindings.
o.bind("CMD + RETURN", "Terminal", o.launch_terminal())
o.bind("CMD + SHIFT + RETURN", "Browser", { omarchy = "browser" })
o.bind("CMD + SHIFT + F", "File manager", { omarchy = "files" })
o.bind("CMD + ALT + SHIFT + F", "File manager (cwd)", { omarchy = "files-cwd" })
o.bind("CMD + SHIFT + B", "Browser", { omarchy = "browser" })
o.bind("CMD + SHIFT + ALT + B", "Browser (private)", { omarchy = "browser --private" })
o.bind("CMD + SHIFT + N", "Editor", { omarchy = "editor" })

if o.preinstalled_bindings_enabled() then
  -- Bindings for preinstalled Omarchy applications, TUIs, and web apps.
  o.bind("CMD + ALT + RETURN", "Tmux", { omarchy = "terminal-tmux" })
  o.bind("CMD + CTRL + RETURN", "Herdr", { omarchy = "terminal-herdr" })
  o.bind("CMD + SHIFT + Q", "Calculator", "omacalc")
  o.bind("XF86Calculator", "Calculator", "omacalc")
  o.bind("CMD + SHIFT + ALT + M", "Music TUI", { tui = "cliamp", focus = true })
  if o.cmd_present("lazydocker") then
    o.bind("CMD + SHIFT + D", "Docker", { tui = "omarchy-launch-docker-tui" })
  end
  o.bind("CMD + SHIFT + O", "Obsidian", { launch = "obsidian", focus = "^obsidian$" })
  o.bind("CMD + SHIFT + W", "Omawrite", { launch = "omawrite" })
  o.bind("CMD + SHIFT + " .. keyboard.key("SLASH"), "Passwords", { omarchy = "1password" })

  -- Hotkeys for apps and web apps whose services depend on the region
  -- (docs/regions.md).
  require("default.hypr.require_optional").module("default.hypr.bindings.regions." .. o.region())
end
