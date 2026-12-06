#!/usr/bin/env bash
set -euo pipefail
cd -- "$(dirname -- "${BASH_SOURCE[0]}")"
[[ $EUID != 0 ]] || { echo 'Run as your desktop user, not root'; exit 1; }
bash scripts/backup.sh
sudo apt update
sudo apt install -y git sassc gtk2-engines-murrine gnome-themes-extra gnome-tweaks gnome-shell-extension-manager gnome-shell-extension-user-theme papirus-icon-theme kitty fonts-jetbrains-mono dconf-cli
bash scripts/appearance.sh
bash scripts/restore.sh
echo 'Log out and back in if necessary. Install missing extensions using Extension Manager, then rerun scripts/restore.sh.'
