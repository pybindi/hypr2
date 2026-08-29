#!/usr/bin/env bash
#
# hypr2 installer
#
#   - backs up existing configs,
#   - copies the rice configs into ~/.config,
#   - installs the power menu script and the wallpaper,
#   - installs missing dependencies via your package manager.
#
# Usage:
#   ./install.sh                  # install dependencies + copy configs
#   ./install.sh --no-deps        # copy configs only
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
  --no-deps skip dependency install, only copy configs
  --help    show this help

Examples:
  ./install.sh                     install deps (prompt) + copy configs
  ./install.sh --no-deps           just copy configs and set up wallpaper + scripts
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

# AUR-only packages (Arch): not available in the official repos.
declare -A AUR_DEPS=(
    [wlogout]="wlogout"
    [grimblast]="grimblast-git"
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
    local pkg_mgr mgr deps=() aur_missing=() key helper=""
    pkg_mgr="$(detect_pkg_mgr)"

    case "$pkg_mgr" in
        pacman)  mgr="pacman"; declare -n TABLE="PACMAN_DEPS" ;;
        dnf)     mgr="dnf";    declare -n TABLE="DNF_DEPS"    ;;
        apt)     mgr="apt";    declare -n TABLE="APT_DEPS"    ;;
        *)
            warn "Unknown package manager — skipping dependency install."
            warn "Install manually: Hyprland, Waybar, Dunst, rofi, Wlogout,"
            warn "Kitty, hyprpaper, dolphin, nm-applet, grim, slurp,"
            warn "grimblast, playerctl, brightnessctl, wireplumber,"
            warn "pipewire-pulse, hyprlock and a Nerd Font."
            return ;;
    esac

    for key in "${!TABLE[@]}"; do
        if ! command -v "$key" >/dev/null 2>&1; then
            deps+=("${TABLE[$key]}")
        fi
    done

    # Arch-only: wlogout and grimblast live in the AUR — needs yay/paru.
    if [[ "$pkg_mgr" == "pacman" ]]; then
        command -v paru >/dev/null 2>&1 && helper="paru"
        command -v yay  >/dev/null 2>&1 && helper="yay"
        for key in "${!AUR_DEPS[@]}"; do
            if ! command -v "$key" >/dev/null 2>&1; then
                aur_missing+=("${AUR_DEPS[$key]}")
            fi
        done
    fi

    if ((${#deps[@]} == 0)) && ((${#aur_missing[@]} == 0)); then
        say "All dependencies are already installed."
        return
    fi

    if ((${#deps[@]})); then
        say "Installing missing dependencies with $mgr:"
        printf '   %s\n' "${deps[@]}"
        printf "${Y}This will use sudo.${R}\n"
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
    fi

    if ((${#aur_missing[@]})); then
        if [[ -n "$helper" ]]; then
            say "Installing AUR packages with $helper:"
            printf '   %s\n' "${aur_missing[@]}"
            "$helper" -S --needed "${aur_missing[@]}"
        else
            warn "AUR-only packages missing (no AUR helper found):"
            printf '   %s\n' "${aur_missing[@]}"
            warn "Install an AUR helper first, e.g.:"
            warn "  git clone https://aur.archlinux.org/yay.git && cd yay && makepkg -si"
            warn "then re-run ./install.sh"
        fi
    fi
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

install_deps_flag=1

for arg in "$@"; do
    case "$arg" in
        --no-deps) install_deps_flag=0 ;;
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