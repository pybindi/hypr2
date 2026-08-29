#!/usr/bin/env bash
#
# hypr2 installer
#
#   - backs up existing configs,
#   - copies the rice configs into ~/.config,
#   - installs the power menu script and the wallpaper,
#   - optionally installs missing dependencies via your package manager.
#
# Usage:
#   ./install.sh                 # copy configs (skips dependency install)
#   ./install.sh --deps          # copy configs AND install dependencies
#   ./install.sh --help

set -euo pipefail

NAME="hypr2"
SRC="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"

CONFIG_SRC="$SRC/.config"
BACKUP_DIR="$HOME/.config/$NAME-backup"
BACKUP_AT="$BACKUP_DIR/backup-$(date +%Y%m%d-%H%M%S)"
DOTDIRS=(hypr waybar dunst rofi kitty wlogout)

B="\033[1;34m"
C="\033[1;36m"
G="\033[1;32m"
Y="\033[1;33m"
R="\033[0m"

say()  { printf "${G}[+]${R} %s\n" "$*"; }
warn() { printf "${Y}[!]${R} %s\n" "$*"; }
die()  { printf "${R}[x]${R} %s\n" "$*" >&2; exit 1; }

usage() {
    cat <<EOF
hypr2 installer

Options:
  --deps    also install missing dependencies with the system package manager
  --help    show this help

Examples:
  ./install.sh        copy configs and set up wallpaper + scripts
  ./install.sh --deps additionally install Hyprland, Waybar, rofi, etc.
EOF
}

detect_pkg_mgr() {
    command -v pacman >/dev/null 2>&1 && { echo "pacman"; return; }
    command -v dnf    >/dev/null 2>&1 && { echo "dnf";    return; }
    command -v apt    >/dev/null 2>&1 && { echo "apt";    return; }
    echo "unknown"
}

declare -A PACMAN_DEPS=(
    [hyprland]="hyprland"
    [waybar]="waybar"
    [dunst]="dunst"
    [rofi]="rofi"
    [wlogout]="wlogout"
    [kitty]="kitty"
    [hyprpaper]="hyprpaper"
    [dolphin]="dolphin"
    [network-manager-applet]="network-manager-applet"
    [grim]="grim"
    [slurp]="slurp"
    [playerctl]="playerctl"
    [brightnessctl]="brightnessctl"
    [wireplumber]="wireplumber"
    [pipewire-pulse]="pipewire-pulse"
    [hyprlock]="hyprlock"
    [ttf-jetbrains-mono-nerd]="ttf-jetbrains-mono-nerd"
)

# DNF / APT package names (best-effort; names vary between distros).
declare -A DNF_DEPS=(
    [hyprland]="hyprland"
    [waybar]="waybar"
    [dunst]="dunst"
    [rofi]="rofi"
    [wlogout]="wlogout"
    [kitty]="kitty"
    [hyprpaper]="hyprpaper"
    [dolphin]="dolphin"
    [network-manager-applet]="nm-connection-editor"
    [grim]="grim"
    [slurp]="slurp"
    [playerctl]="playerctl"
    [brightnessctl]="brightnessctl"
    [wireplumber]="wireplumber"
    [pipewire-pulse]="pipewire-pulse"
    [hyprlock]="hyprlock"
    [ttf-jetbrains-mono-nerd]="jetbrains-mono-fonts-all"
)

declare -A APT_DEPS=(
    [hyprland]="hyprland"
    [waybar]="waybar"
    [dunst]="dunst"
    [rofi]="rofi"
    [wlogout]="wlogout"
    [kitty]="kitty"
    [hyprpaper]="hyprpaper"
    [dolphin]="dolphin"
    [network-manager-applet]="network-manager-gnome"
    [grim]="grim"
    [slurp]="slurp"
    [playerctl]="playerctl"
    [brightnessctl]="brightnessctl"
    [wireplumber]="wireplumber"
    [pipewire-pulse]="pipewire-pulse"
    [hyprlock]="hyprlock"
    [ttf-jetbrains-mono-nerd]="fonts-jetbrains-mono"
)

install_deps() {
    local pkg_mgr mgr deps=() key absence=0
    pkg_mgr="$(detect_pkg_mgr)"

    case "$pkg_mgr" in
        pacman)  mgr="pacman";  declare -n TABLE="PACMAN_DEPS" ;;
        dnf)     mgr="dnf";     declare -n TABLE="DNF_DEPS"    ;;
        apt)     mgr="apt";     declare -n TABLE="APT_DEPS"    ;;
        *)
            warn "Unknown package manager — skipping dependency install."
            warn "Install manually: Hyprland, Waybar, Dunst, rofi, Wlogout,"
            warn "Kitty, hyprpaper, dolphin, nm-applet, grim, slurp,"
            warn "playerctl, brightnessctl, wireplumber, pipewire-pulse,"
            warn "hyprlock and a Nerd Font."
            return ;;
    esac

    for key in "${!TABLE[@]}"; do
        if ! command -v "$key" >/dev/null 2>&1; then
            deps+=("${TABLE[$key]}")
        fi
    done

    if ((${#deps[@]} == 0)); then
        say "All dependencies are already installed."
        return
    fi

    say "Installing missing dependencies with $mgr:"
    printf '   %s\n' "${deps[@]}"
    printf '${Y}This will use sudo.\n${R}'
    read -r -p "Continue? [Y/n] " ans
    [[ "${ans:-y}" =~ ^[Yy]$ ]] || { warn "Skipping dependency install."; return; }

    case "$mgr" in
        pacman)
            sudo pacman -S --needed "${deps[@]}"
            ;;
        dnf)
            sudo dnf install -y "${deps[@]}"
            ;;
        apt)
            sudo apt update
            sudo apt install -y "${deps[@]}"
            ;;
    esac
}

backup_and_copy() {
    local dir
    say "Copying configs from $SRC/.config"

    # Back up only the config dirs this rice touches.
    for dir in "${DOTDIRS[@]}"; do
        if [[ -e "$HOME/.config/$dir" ]]; then
            mkdir -p "$BACKUP_AT"
            cp -r "$HOME/.config/$dir" "$BACKUP_AT/"
        fi
    done
    if [[ -d "$BACKUP_AT" ]]; then
        say "Existing configs backed up to $BACKUP_AT"
    fi

    mkdir -p "$HOME/.config"
    for dir in "${DOTDIRS[@]}"; do
        cp -r "$CONFIG_SRC/$dir" "$HOME/.config/"
    done

    say "Power menu script -> ~/.local/bin/powermenu"
    mkdir -p "$HOME/.local/bin"
    cp "$SRC/.local/bin/powermenu" "$HOME/.local/bin/powermenu"
    chmod +x "$HOME/.local/bin/powermenu"

    say "Wallpaper -> ~/wallpaper.png  (path referenced by hyprpaper.conf)"
    cp "$SRC/wallpaper.png" "$HOME/wallpaper.png"
}

install_deps_flag=0

for arg in "$@"; do
    case "$arg" in
        --deps) install_deps_flag=1 ;;
        --help|-h) usage; exit 0 ;;
        *) die "Unknown argument: $arg (see --help)" ;;
    esac
done

say "Installing $NAME from $SRC"

if ((install_deps_flag)); then
    install_deps
fi

backup_and_copy

if fc-list 2>/dev/null | grep -qi "JetBrains.*Nerd"; then
    warn "Nerd Font not found — install one (e.g. ttf-jetbrains-mono-nerd) so Waybar icons render."
fi

say "Done! Log out and back in (or reboot) and select Hyprland in your display manager."
if command -v hyprctl >/dev/null 2>&1 && hyprctl instances >/dev/null 2>&1; then
    say "A Hyprland session is running — you can hot-reload with: hyprctl reload"
fi