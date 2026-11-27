#!/bin/sh
#
# Let the docker CLI find Homebrew's buildx/compose plugins, store registry
# logins in the Keychain, and run colima as a login service so `docker` works
# without starting anything by hand.

config="$HOME/.docker/config.json"
plugins="$(brew --prefix)/lib/docker/cli-plugins"

mkdir -p "$(dirname "$config")"
[ -f "$config" ] || echo '{}' > "$config"
jq --arg dir "$plugins" \
  '.cliPluginsExtraDirs = ((.cliPluginsExtraDirs // []) + [$dir] | unique) | .credsStore = "osxkeychain"' \
  "$config" > "$config.tmp" && mv "$config.tmp" "$config"

brew services start colima
