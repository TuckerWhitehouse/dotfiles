#!/bin/sh
#
# Rosetta 2, Apple's Intel-app translator: Minecraft's launcher is Intel-only,
# and CrossOver (with NotProton) runs Windows games through it. Asks you to
# accept Apple's license the first time.

if ! /usr/bin/pgrep -q oahd; then
  sudo softwareupdate --install-rosetta
fi

# OpenRCT2: Homebrew disabled its cask (the app isn't notarized), so fetch the
# latest macOS release from its GitHub if it isn't installed. curl doesn't mark
# the download as quarantined, so Gatekeeper doesn't block the first launch.
# It needs the original RollerCoaster Tycoon 2 files (GOG or Steam copy).
apps="${OPENRCT2_APPS:-/Applications}"
if ! [ -d "$apps/OpenRCT2.app" ] && ! [ -d "$HOME/Applications/OpenRCT2.app" ]; then
  url=$(curl -fsSL https://api.github.com/repos/OpenRCT2/OpenRCT2/releases/latest |
    grep -o '"browser_download_url": *"[^"]*-macos-universal\.zip"' | cut -d '"' -f 4)
  if [ -n "$url" ]; then
    echo "  Installing OpenRCT2 from $url"
    zip="$(mktemp -d)/openrct2.zip"
    curl -fsSL -o "$zip" "$url" && ditto -x -k "$zip" "$apps"
    rm -rf "$(dirname "$zip")"
  else
    echo "  Couldn't find OpenRCT2's macOS download; get it from https://openrct2.io"
  fi
fi
