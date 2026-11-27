#!/usr/bin/env zsh

eval "$(fnm env)"

fnm install --lts
fnm default lts-latest
fnm use lts-latest

# Cloudflare CLI (no Homebrew formula exists). Installed into ~/.local rather
# than a Node version's global dir, so it survives Node upgrades; the `cf`
# alias in fnm.zsh runs it on the default Node. Rerun to update it.
npm install --global --prefix "$HOME/.local" cf
