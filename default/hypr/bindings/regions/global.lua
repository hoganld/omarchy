-- Hotkeys for the preinstalled apps and web apps whose services depend on the
-- region, everywhere without a region file of its own (docs/regions.md).
o.bind("CMD + SHIFT + M", "Music", { omarchy = "spotify" })
o.bind("CMD + SHIFT + G", "Signal", { omarchy = "signal" })
o.bind("CMD + SHIFT + C", "Calendar", { webapp = "https://app.hey.com/calendar/weeks/" })
o.bind("CMD + SHIFT + E", "Email", { webapp = "https://app.hey.com" })
o.bind("CMD + SHIFT + ALT + E", "New email", { webapp = "https://app.hey.com/messages/new?display=standalone&new_window=true" })
o.bind("CMD + SHIFT + Y", "YouTube", { webapp = "https://youtube.com/" })
o.bind("CMD + SHIFT + S", "Google Maps", { webapp = "https://maps.google.com/", focus = true })
o.bind("CMD + SHIFT + X", "X", { webapp = "https://x.com/" })
o.bind("CMD + SHIFT + ALT + X", "X Post", { webapp = "https://x.com/compose/post" })
