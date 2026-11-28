#!/usr/bin/env bash
#
# Set the apps in the Dock, in order. Run by script/bootstrap on a new Mac;
# run it again by hand to reset the Dock to this list.

apps=(
  "Google Chrome"
  "Visual Studio Code"
  "Ghostty"
  "Notes"
  "Reminders"
  "Music"
)

dockutil --remove all --no-restart > /dev/null

for app in "${apps[@]}"; do
  for dir in /Applications ~/Applications /System/Applications \
      /System/Volumes/Preboot/Cryptexes/App/System/Applications; do
    if [ -d "$dir/$app.app" ]; then
      dockutil --add "$dir/$app.app" --no-restart > /dev/null
      continue 2
    fi
  done
  echo "  dock: $app isn't installed, skipped"
done

killall Dock
