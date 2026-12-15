-- App-specific tweaks (listed directly so Hyprland reloads avoid shelling out).
local modules = {
  "1password",
  "bitwarden",
  "browser",
  "captive-portal",
  "davinci-resolve",
  "hermes",
  "inkscape",
  "jetbrains",
  "localsend",
  "omarchy-shell",
  "pip",
  "screenshot-selection",
  "system",
  "telegram",
  "terminals",
  "webcam-overlay",
}

for _, name in ipairs(modules) do
  require("default.hypr.apps." .. name)
end
