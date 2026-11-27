#!/usr/bin/env zsh

# Enable Touch ID for `sudo` via /etc/pam.d/sudo_local, which (unlike
# /etc/pam.d/sudo) survives macOS updates. Built from Apple's own template.
if ! grep -qs '^auth.*pam_tid.so' /etc/pam.d/sudo_local; then
  sed 's/^#auth/auth/' /etc/pam.d/sudo_local.template | sudo tee /etc/pam.d/sudo_local > /dev/null
fi

# Command Line Tools (Homebrew's installer normally handles this already)
if ! xcode-select -p &> /dev/null; then
  xcode-select --install
fi
