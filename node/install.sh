#!/usr/bin/env zsh

eval "$(fnm env)"

fnm install --lts
fnm default lts-latest
fnm use lts-latest

# Every `npm install -g` goes to ~/.local (bin/ is on PATH) instead of the
# current Node version's folder, so global packages survive Node upgrades.
# Written to ~/.npmrc, which stays a plain local file (npm login adds tokens).
npm config set prefix "$HOME/.local"

# Global CLIs. Rerun to update them.
#   cf               Cloudflare CLI (no Homebrew formula); aliased in fnm.zsh
#                    to run on the default Node
#   corepack         yarn and pnpm, at the version each project's
#                    packageManager field pins (Node 25+ no longer bundles it)
#   @playwright/cli  browser automation
npm install --global cf corepack @playwright/cli
