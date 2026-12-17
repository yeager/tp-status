#!/bin/sh
# Install desktop launchers and matching icons into a prefix or package root.
set -eu
root=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
destination="${DESTDIR:-}${PREFIX:-/usr/local}"
install -Dm644 "$root/data/icons/se.danielnylander.tp-status.svg" "$destination/share/icons/hicolor/scalable/apps/se.danielnylander.tp-status.svg"
install -Dm644 "$root/data/se.danielnylander.tp-status.desktop" "$destination/share/applications/se.danielnylander.tp-status.desktop"
