# tp status [![Version](https://img.shields.io/badge/version-0.2.0-blue.svg)](https://github.com/yeager/tp-status)



## Description

tp status is a GTK4/Adwaita application 

[Application description will be added based on individual repo functionality]

## Features

- Modern GTK4/Adwaita interface
- [Feature list to be customized per repo]



## Installation

### APT Repository (Debian/Ubuntu)

```bash
echo "deb https://yeager.github.io/debian-repo stable main" | sudo tee /etc/apt/sources.list.d/yeager-l10n.list
sudo apt update
sudo apt install tp-status
```

### DNF Repository (Fedora/RHEL)

```bash
sudo dnf config-manager --add-repo https://yeager.github.io/rpm-repo/yeager-l10n.repo
sudo dnf install tp-status
```

### Building from Source

```bash
git clone https://github.com/yeager/tp-status.git
cd tp-status
pip install -e .
```

## Translation

This application is managed on Transifex: https://app.transifex.com/danielnylander/tp-status/

Available in 11 languages: Swedish, German, French, Spanish, Italian, Portuguese, Dutch, Polish, Czech, Russian, and Chinese (Simplified).

## License

GPL-3.0-or-later

## Author

Daniel Nylander (daniel@danielnylander.se)

## Desktop icon installation

The application ships its own scalable desktop icon. Its desktop launchers and matching icon names, including compatibility aliases,
are declared in the Python package metadata.
To install only these assets for an existing local installation:

```sh
PREFIX="$HOME/.local" sh scripts/install-desktop-assets.sh
gtk-update-icon-cache -f -t "$HOME/.local/share/icons/hicolor"
update-desktop-database "$HOME/.local/share/applications"
```

Package builders can use `DESTDIR="$package_root" PREFIX=/usr` with the same
installer. No application binaries or user settings are changed by this script.

## Desktop package release

Run `python3 scripts/build-desktop-release.py --rpm` with gettext, dpkg, RPM and
desktop-file-utils installed. The builder validates launcher/icon pairs, creates
DEB and RPM packages, and writes source, build metadata and SHA-256 checksums.
The **Desktop package release** workflow builds the exact selected commit and
publishes a versioned GitHub release after package validation. Runtime dependencies
are declared in `desktop-release.json`; package installation does not run pip.
