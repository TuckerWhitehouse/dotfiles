#!/usr/bin/env zsh

eval "$(fnm env)"

fnm install --lts
fnm default lts-latest
fnm use lts-latest

# Global CLIs, installed into ~/.local (on PATH) rather than a Node version's
# global dir, so Node upgrades don't drop them. Rerun to update them.
#   cf               Cloudflare CLI (no Homebrew formula); aliased in fnm.zsh
#                    to run on the default Node
#   corepack         yarn and pnpm, at the version each project's
#                    packageManager field pins (Node 25+ no longer bundles it)
#   @playwright/cli  browser automation
npm install --global --prefix "$HOME/.local" cf corepack @playwright/cli
