#!/usr/bin/env zsh

# Touch ID for `sudo`.
#
# Apple's pam_tid.so goes through the system authorization dialog, which on
# this Mac mini (Touch ID on the Magic Keyboard) only ever offers a password.
# So we build our own small module, pam_touchid.m, which asks for Touch ID
# directly, and point /etc/pam.d/sudo_local at it. sudo_local (unlike
# /etc/pam.d/sudo) survives macOS updates. The password still works whenever
# Touch ID doesn't.
#
# If sudo ever breaks because of this, an admin can still undo it without sudo:
#   osascript -e 'do shell script "rm /etc/pam.d/sudo_local" with administrator privileges'

topic=${0:A:h}
module=/usr/local/lib/pam/pam_touchid.so
build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT

if ! clang -bundle -fobjc-arc -O2 -o "$build/pam_touchid.so" "$topic/pam_touchid.m" \
    -framework Foundation -framework LocalAuthentication -framework Security -lpam; then
  echo "system: couldn't build pam_touchid, leaving sudo as it is" >&2
  exit 1
fi

if ! cmp -s "$build/pam_touchid.so" "$module"; then
  sudo install -d -o root -g wheel -m 755 /usr/local/lib /usr/local/lib/pam
  sudo install -o root -g wheel -m 444 "$build/pam_touchid.so" "$module"
fi

sudo_local="# sudo_local: written by ~/.dotfiles/system/install.sh (survives macOS updates)
# Touch ID for sudo, via $module (source: system/pam_touchid.m).
auth       sufficient     $module"

if [[ "$(cat /etc/pam.d/sudo_local 2>/dev/null)" != "$sudo_local" ]]; then
  print -r -- "$sudo_local" | sudo tee /etc/pam.d/sudo_local > /dev/null
fi
