#!/bin/sh
#
# Always-on Mac mini: never sleeps, comes back after a power cut or freeze,
# and is reachable over SSH and Tailscale. Opt in via ~/.dotfiles-topics.

# Power: never sleep the machine or disks (the display still sleeps), restart
# after power loss, wake for network access, keep TCP alive.
sudo pmset -a sleep 0 disksleep 0 displaysleep 10 powernap 0 \
  autorestart 1 womp 1 tcpkeepalive 1

# Restart automatically if the system freezes
sudo systemsetup -setrestartfreeze on > /dev/null 2>&1

# Remote Login (SSH). `systemsetup -setremotelogin` needs Full Disk Access for
# the terminal, so load sshd's launch daemon directly instead.
if ! sudo launchctl print system/com.openssh.sshd > /dev/null 2>&1; then
  sudo launchctl enable system/com.openssh.sshd
  sudo launchctl bootstrap system /System/Library/LaunchDaemons/ssh.plist 2> /dev/null ||
    echo "  Couldn't enable Remote Login; turn it on in System Settings → General → Sharing."
fi

# Tailscale: start tailscaled at boot, then log in once (prints an auth URL)
sudo brew services start tailscale
if ! tailscale status > /dev/null 2>&1; then
  sudo tailscale up
fi

# Docker: keep colima running, so containers come back after a restart (the
# docker topic otherwise starts it on demand). It's a login item, so it needs
# a logged-in user: automatic login, or the FileVault unlock (which logs in).
brew services start colima

if fdesetup isactive > /dev/null 2>&1; then
  echo "  Note: FileVault is on, so after a power cut this Mac waits at the unlock"
  echo "  screen before sshd/tailscaled start. Unlock it locally, or turn FileVault off."
elif [ -z "$(defaults read /Library/Preferences/com.apple.loginwindow autoLoginUser 2> /dev/null)" ]; then
  echo "  Note: turn on automatic login (System Settings → Users & Groups) so colima"
  echo "  and your containers come back after a power cut without anyone logging in."
fi
