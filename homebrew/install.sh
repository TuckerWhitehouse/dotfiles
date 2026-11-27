#!/bin/sh
#
# Homebrew
#
# Installs Homebrew into /opt/homebrew (Apple silicon) if it's missing.

if ! [ -x /opt/homebrew/bin/brew ]
then
  echo "  Installing Homebrew for you."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi

exit 0
