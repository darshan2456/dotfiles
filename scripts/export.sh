#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.."
mkdir -p config/{gnome,kitty}
dconf dump /org/gnome/desktop/interface/ > config/gnome/interface.ini
dconf dump /org/gnome/desktop/background/ > config/gnome/background.ini
dconf dump /org/gnome/desktop/wm/preferences/ > config/gnome/wm.ini
dconf dump /org/gnome/shell/extensions/dash-to-dock/ > config/gnome/dock.ini
dconf dump /org/gnome/shell/extensions/vitals/ > config/gnome/vitals.ini
dconf dump /org/gnome/shell/extensions/blur-my-shell/ \
    > config/gnome/blur-my-shell.ini
cp "$HOME/.config/kitty/kitty.conf" config/kitty/kitty.conf
echo 'Export complete. Review files for personal paths and secrets before committing.'
