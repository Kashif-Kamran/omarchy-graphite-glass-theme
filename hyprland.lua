-- Graphite Glass: frosted glass windows with a light specular edge.
-- Omarchy loads a theme's hyprland.lua with its defaults (default/hypr/omarchy.lua).

-- Bright hairline that fades across the window, like light catching a glass edge.
local active_border_color = { colors = { "rgba(ffffffb3)", "rgba(aed5ff40)" }, angle = 45 }
local inactive_border_color = "rgba(ffffff0a)"

hl.config({
  general = {
    border_size = 1,
    col = {
      active_border = active_border_color,
      inactive_border = inactive_border_color,
    },
  },

  group = {
    col = {
      border_active = active_border_color,
      border_inactive = inactive_border_color,
    },
  },

  decoration = {
    -- Focus reads as depth: the focused pane floats on a deep shadow,
    -- the rest lie nearly flat on the wallpaper.
    shadow = {
      enabled = true,
      range = 32,
      render_power = 3,
      offset = "0 10",
      color = "rgba(00000099)",
      color_inactive = "rgba(00000014)",
    },

    -- Frosted, not smeared: enough passes to kill detail, vibrancy keeps colour,
    -- noise stops banding. ponytail: passes = 2 for the iGPU; 3 is silkier.
    blur = {
      enabled = true,
      size = 8,
      passes = 2,
      noise = 0.02,
      contrast = 1.0,
      brightness = 1.0,
      vibrancy = 0.25,
      vibrancy_darkness = 0.2,
      popups = true,
      xray = false,
    },
  },
})

-- Terminals do their own background alpha (foot.ini), so keep the window itself
-- fully opaque: text never fades with the glass.
o.window({ tag = "terminal" }, { opacity = "1.0 override 1.0 override" })

-- Blur behind Omarchy shell surfaces; ignore_alpha skips fully clear pixels
-- (shadows, rounded-corner gutters) so they don't get a blurred box.
hl.layer_rule({
  match = { namespace = "^(omarchy-(bar|menu|notifications|osd|polkit|clipboard|emojis|keyboard-panel|reminders|network-qr))$" },
  blur = true,
  ignore_alpha = 0.2,
})

-- VS Code: a touch more glass than other apps; its theme (vscode-theme.json)
-- keeps text bright enough to stay legible through it.
o.window({ class = "^(com\\.microsoft\\.VSCode|[Cc]ode|code-oss|[Cc]ursor)$" }, { opacity = "0.84 override 0.84 override" })   -- same glass focused or not
