#!/usr/bin/env bash
set -euo pipefail

cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."

# Restore GNOME configurations
load() {
    if [[ -s "config/gnome/$1.ini" ]]; then
        dconf load "$2" < "config/gnome/$1.ini"
    fi
}

load interface /org/gnome/desktop/interface/
load wm /org/gnome/desktop/wm/preferences/
load dock /org/gnome/shell/extensions/dash-to-dock/
load vitals /org/gnome/shell/extensions/vitals/
load blur-my-shell /org/gnome/shell/extensions/blur-my-shell/
load openbar /org/gnome/shell/extensions/openbar/

# Restore wallpaper
# Wallpaper paths are machine-specific.
if [[ -f assets/wallpapers/wallpaper.jpg ]]; then
    for key in picture-uri picture-uri-dark; do
        gsettings set org.gnome.desktop.background "$key" \
            "file://$PWD/assets/wallpapers/wallpaper.jpg"
    done
fi

# Restore Kitty configuration
mkdir -p "$HOME/.config/kitty"

cp config/kitty/kitty.conf "$HOME/.config/kitty/kitty.conf"

# Enable GNOME extensions
for ext in \
    user-theme@gnome-shell-extensions.gcampax.github.com \
    dash-to-dock@micxgx.gmail.com \
    Vitals@CoreCoding.com \
    blur-my-shell@aunetx
do
    if gnome-extensions list | grep -Fxq "$ext"; then
        gnome-extensions enable "$ext" || \
            echo "Could not enable $ext; retry after login"
    else
        echo "Missing extension: $ext"
    fi
done

# Apply Tokyo Night Shell theme
if gsettings list-schemas | grep -Fxq org.gnome.shell.extensions.user-theme; then
    gsettings set org.gnome.shell.extensions.user-theme name 'Tokyonight-Dark'
else
    echo 'Select Tokyonight-Dark in Tweaks after enabling User Themes.'
fi

# Keep automatic tiling disabled by default
if gnome-extensions list | grep -Fxq forge@jmmaranan.com; then
    gnome-extensions disable forge@jmmaranan.com
fi
