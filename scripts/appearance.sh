#!/usr/bin/env bash
set -euo pipefail
work=$(mktemp -d)
trap 'rm -rf -- "$work"' EXIT
mkdir -p "$HOME/.local/share/themes" "$HOME/.config/gtk-4.0" "$HOME/.config/kitty"
git clone --depth 1 https://github.com/Fausto-Korpsvart/Tokyonight-GTK-Theme.git "$work/theme"
cd "$work/theme/themes"
bash install.sh -d "$HOME/.local/share/themes" -c dark
theme="$HOME/.local/share/themes/Tokyonight-Dark"
[[ -f "$theme/gtk-4.0/gtk.css" ]]
cp -a "$theme/gtk-4.0/." "$HOME/.config/gtk-4.0/"
gsettings set org.gnome.desktop.interface gtk-theme 'Tokyonight-Dark'
gsettings set org.gnome.desktop.interface icon-theme 'Papirus-Dark'
gsettings set org.gnome.desktop.interface color-scheme 'prefer-dark'
