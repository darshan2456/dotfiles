#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
load() { if [[ -s "config/gnome/$1.ini" ]]; then dconf load "$2" < "config/gnome/$1.ini"; fi; }
load interface /org/gnome/desktop/interface/
load wm /org/gnome/desktop/wm/preferences/
load dock /org/gnome/shell/extensions/dash-to-dock/
load vitals /org/gnome/shell/extensions/vitals/
# Wallpaper paths are machine-specific; use a bundled, licensed image if available.
if [[ -f assets/wallpapers/wallpaper.jpg ]]; then
  for key in picture-uri picture-uri-dark; do
    gsettings set org.gnome.desktop.background "$key" "file://$PWD/assets/wallpapers/wallpaper.jpg"
  done
fi
mkdir -p "$HOME/.config/kitty"
cp config/kitty/kitty.conf "$HOME/.config/kitty/kitty.conf"
for ext in user-theme@gnome-shell-extensions.gcampax.github.com dash-to-dock@micxgx.gmail.com Vitals@CoreCoding.com; do
  if gnome-extensions list | grep -Fxq "$ext"; then
    gnome-extensions enable "$ext" || echo "Could not enable $ext; retry after login"
  else echo "Missing extension: $ext"; fi
done
if gsettings list-schemas | grep -Fxq org.gnome.shell.extensions.user-theme; then
  gsettings set org.gnome.shell.extensions.user-theme name 'Tokyonight-Dark'
else echo 'Select Tokyonight-Dark in Tweaks after enabling User Themes.'; fi
if gnome-extensions list | grep -Fxq forge@jmmaranan.com; then gnome-extensions disable forge@jmmaranan.com; fi
