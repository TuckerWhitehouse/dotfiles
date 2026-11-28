#!/bin/sh
#
# Let the docker CLI find Homebrew's buildx/compose plugins and store registry
# logins in the Keychain. Then: on the mac-mini, colima runs all the time
# (mac-mini/install.sh); everywhere else it starts on first `docker` use
# (bin/docker) and a launch agent stops it once it's idle.

config="$HOME/.docker/config.json"
plugins="$(brew --prefix)/lib/docker/cli-plugins"

mkdir -p "$(dirname "$config")"
[ -f "$config" ] || echo '{}' > "$config"
jq --arg dir "$plugins" \
  '.cliPluginsExtraDirs = ((.cliPluginsExtraDirs // []) + [$dir] | unique) | .credsStore = "osxkeychain"' \
  "$config" > "$config.tmp" && mv "$config.tmp" "$config"

label="com.dotfiles.colima-idle-stop"
agent="$HOME/Library/LaunchAgents/$label.plist"
domain="gui/$(id -u)"

launchctl bootout "$domain/$label" 2> /dev/null
rm -f "$agent"

if ! script/topics | grep -qx mac-mini; then
  mkdir -p "$(dirname "$agent")"
  cat > "$agent" <<PLIST
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>Label</key>
  <string>$label</string>
  <key>ProgramArguments</key>
  <array>
    <string>/bin/sh</string>
    <string>$PWD/docker/colima-idle-stop.sh</string>
  </array>
  <key>StartInterval</key>
  <integer>300</integer>
</dict>
</plist>
PLIST
  launchctl bootstrap "$domain" "$agent"
fi
