# Graphite Glass for Omarchy

> Part of [Graphite Glass for Omarchy](https://github.com/Kashif-Kamran/omarchy-graphite-glass), which installs the theme, notch, notifications and lock screen in one go.

Frosted graphite glass over soft aurora wallpapers. Translucent, blurred surfaces with a
cool blue-graphite tint, a light specular edge on window borders, and high-contrast text so
the glass never costs legibility.

![Graphite Glass](preview.png)

## Install

```bash
omarchy theme install https://github.com/Kashif-Kamran/omarchy-graphite-glass-theme
```

## What's inside

| File | Styles |
|---|---|
| `colors.toml` | the palette every Omarchy app is generated from |
| `hyprland.lua` | 1px gradient "glass edge" borders, blur and translucency (manual step, see below) |
| `shell.toml` | translucent Omarchy bar, menus and launcher |
| `foot.ini` | translucent terminal (manual step, see below) |
| `vscode-theme.json` | VS Code (load it as a custom theme) |
| `obsidian.css` | Obsidian (copy into your vault's `.obsidian/snippets/`) |
| `icons.theme` | Yaru-blue-dark icons |
| `backgrounds/` | 9 wallpapers |

### Glass windows and terminal (one extra step)

`omarchy theme install` drops `*.lua` and terminal configs from cloned themes, since they can
run code. Colours, bar, icons and wallpapers apply on their own, but the glass borders, blur
and shadows live in `hyprland.lua`, and `foot.ini` is regenerated without translucency.
To get the full look, download the Hyprland file:

```bash
curl -fsSLo ~/.config/hypr/graphite-glass.lua https://raw.githubusercontent.com/Kashif-Kamran/omarchy-graphite-glass-theme/main/hyprland.lua
```

Then add this at the end of `~/.config/hypr/hyprland.lua` (after `require("hypr.looknfeel")`,
so the theme wins over your own borders and blur):

```lua
dofile(os.getenv("HOME") .. "/.config/hypr/graphite-glass.lua")
```

For the translucent terminal, add `alpha=0.58` under `[colors-dark]` in `~/.config/foot/foot.ini`.

## Pairs with

- [omarchy-notch](https://github.com/Kashif-Kamran/omarchy-notch): a Dynamic-Island bar with a side panel for batteries,
  system stats and grouped notifications
- [omarchy-glass-lock](https://github.com/Kashif-Kamran/omarchy-glass-lock): a blurred-wallpaper lock screen

## License

MIT, see [LICENSE](LICENSE). Wallpapers belong to their respective authors.
