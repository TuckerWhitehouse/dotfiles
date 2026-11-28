#!/bin/sh
#
# Rosetta 2, Apple's Intel-app translator: Minecraft's launcher is Intel-only,
# and CrossOver (with NotProton) runs Windows games through it. Asks you to
# accept Apple's license the first time.

if ! /usr/bin/pgrep -q oahd; then
  sudo softwareupdate --install-rosetta
fi
