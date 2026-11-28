#!/bin/sh
#
# Run every 15 minutes by a launch agent (see docker/install.sh). Stops colima
# when no containers were running at two checks in a row, i.e. after 15-30
# idle minutes. Running containers, however quiet, keep it up.

PATH="/opt/homebrew/bin:/usr/bin:/bin"
marker="$HOME/.colima/idle"

if ! colima status > /dev/null 2>&1 || [ -n "$(docker ps --quiet 2> /dev/null)" ]; then
  rm -f "$marker"
elif [ -f "$marker" ]; then
  rm -f "$marker"
  colima stop
else
  touch "$marker"
fi
