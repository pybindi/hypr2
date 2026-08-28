# hypr2

Black & white Hyprland rice.

## Components

| Component | Config |
|---|---|
| Window manager | [Hyprland](https://hyprland.org) (`.config/hypr`) |
| Bar | [Waybar](https://github.com/Alexays/Waybar) (`.config/waybar`) |
| Notifications | [Dunst](https://dunst-project.org) (`.config/dunst`) |
| Launcher | [Rofi](https://github.com/lbonn/rofi) (`.config/rofi`) |
| Power menu | [Wlogout](https://github.com/ArtsyMacaw/wlogout) + rofi script (`.local/bin/powermenu`) |
| Terminal | [Kitty](https://sw.kovidgoyal.net/kitty) (`.config/kitty`) |
| Wallpaper | [hyprpaper](https://github.com/hyprwm/hyprpaper) (`.config/hypr/hyprpaper.conf`) |

## Install

Requirements: Hyprland, Waybar, Dunst, Rofi, Wlogout, Kitty, hyprpaper,
`grimblast`, `playerctl`, `brightnessctl`, `wpctl` (wireplumber),
a [Nerd Font](https://www.nerdfonts.com) (JetBrainsMono Nerd Font used here).

```sh
# copy configs
cp -r .config/* ~/.config/

# power menu script
mkdir -p ~/.local/bin
cp .local/bin/powermenu ~/.local/bin/

# wallpaper (path referenced by hyprpaper.conf)
cp wallpaper.png ~/wallpaper.png
```

## Keybindings

| Keys | Action |
|---|---|
| `SUPER + Return` | Terminal |
| `SUPER + C` | Close window |
| `SUPER + E` | File manager (dolphin) |
| `SUPER + R` | App launcher (rofi) |
| `SUPER + V` | Toggle float |
| `SUPER + Space` | Switch keyboard layout (us/ru) |
| `SUPER + arrows / h j k l` | Focus window |
| `SUPER + SHIFT + arrows / h j k l` | Move window |
| `SUPER + 1-9,0` | Switch workspace |
| `SUPER + S` | Toggle scratchpad |
| `SUPER + Escape` | Power menu |
| `Print` / `SHIFT + Print` | Screenshot (grimblast) |

## Notes

- Intel + NVIDIA setup uses env vars in `hyprland.lua` (NVIDIA DRM GBM).
- The config is written in Hyprland's Lua API (`hyprland.lua`).