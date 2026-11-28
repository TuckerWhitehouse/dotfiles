#!/bin/sh
#
# Run every 5 minutes by a launch agent (see docker/install.sh). Stops colima
# once no containers are running and nothing has run `docker` (bin/docker)
# for 15 minutes. VS Code's Containers view polls docker while it's open, so
# colima stays up while you're looking at it.

PATH="/opt/homebrew/bin:/usr/bin:/bin"
used="$HOME/.colima/last-used"

colima status > /dev/null 2>&1 || exit 0
[ -n "$(docker ps --quiet 2> /dev/null)" ] && exit 0
[ -n "$(find "$used" -mmin -15 2> /dev/null)" ] && exit 0

colima stop
