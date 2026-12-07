# Debian GNOME Dotfiles

Personal desktop configuration for Debian 13 (Trixie), GNOME 48 and Xorg.

## Features
- Tokyo Night GTK and GNOME Shell themes
- Papirus Dark icons
- Dash to Dock and Vitals
- Optional Forge tiling
- Kitty with Tokyo Night colours and transparency

## Capture the current desktop
Run `bash scripts/export.sh` on the configured machine. Review exported files before publishing. Custom fonts must be installed separately.

## Installation
Clone the repository and run `bash install.sh` as your normal desktop user inside GNOME. The installer backs up GNOME, GTK4 and Kitty settings before changing them. It requires sudo for packages and internet access for the upstream theme.

Install Dash to Dock, Vitals, Blur My Shell and optionally Forge using Extension Manager, checking GNOME 48 compatibility. Log out and back in, then run `bash scripts/restore.sh`. Enable User Themes and select Tokyonight-Dark in Tweaks if necessary.

GTK4 styling is an unsupported libadwaita override. Kitty transparency is not background blur. Wallpaper paths are not restored automatically from the export; optionally supply a redistributable `assets/wallpapers/wallpaper.jpg`. Exported GNOME preferences are machine-specific. The upstream theme is not version-pinned.

## Backup
`bash scripts/backup.sh` saves settings under a unique `~/rice-backup.*` directory. To restore GNOME preferences from a backup, use `dconf load /org/gnome/ < /path/to/backup/gnome.ini` and restore the saved GTK4 and Kitty directories as needed.

## Credits
- [Tokyo Night GTK theme](https://github.com/Fausto-Korpsvart/Tokyonight-GTK-Theme)
- [Papirus](https://github.com/PapirusDevelopmentTeam/papirus-icon-theme)
- [Kitty](https://github.com/kovidgoyal/kitty)

Third-party assets retain their original licenses.
