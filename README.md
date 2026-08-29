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

The installer backs up existing configs before overwriting, copies all
configs, installs the power menu script and the wallpaper, and can install
missing dependencies (`pacman`, `dnf`, `apt` supported).

### One command (recommended)

Clone and install in a single line:

```sh
git clone https://github.com/pybindi/hypr2.git && cd hypr2 && ./install.sh
```

If `git clone` fails with `destination path 'hypr2' already exists`, remove the
leftover folder and run it again:

```sh
rm -rf hypr2 && git clone https://github.com/pybindi/hypr2.git && cd hypr2 && ./install.sh
```

Run it again any time with `--deps` to also install missing dependencies:

```sh
./install.sh
./install.sh --deps
```

### Manual install

```sh
# copy configs
cp -r .config/* ~/.config/

# power menu script
mkdir -p ~/.local/bin
cp .local/bin/powermenu ~/.local/bin/
chmod +x ~/.local/bin/powermenu

# wallpaper (path referenced by hyprpaper.conf)
cp wallpaper.png ~/wallpaper.png
```

## Keybindings

| Keys | Action |
|---|---|
| `SUPER + Return` | Terminal |
| `SUPER + C` | Close window |
| `SUPER + E` | File manager (dolphin) |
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


## Screenshots

<img width="1920" height="1080" alt="screenshot-2026-08-28-202807" src="https://github.com/user-attachments/assets/e8a2e783-a405-4e9a-a46e-11eff152ff19" />

## Wallpaper

<img width="1920" height="1080" alt="wallpaper" src="https://github.com/user-attachments/assets/47920113-4f99-4236-97a6-3358b9f8592b" />
