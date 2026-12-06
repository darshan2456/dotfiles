#!/usr/bin/env bash
set -euo pipefail
backup=$(mktemp -d "$HOME/rice-backup.XXXXXXXX")
dconf dump /org/gnome/ > "$backup/gnome.ini"
for dir in gtk-4.0 kitty; do
  if [[ -d "$HOME/.config/$dir" ]]; then cp -a "$HOME/.config/$dir" "$backup/"; fi
done
printf 'Backup: %s\n' "$backup"
