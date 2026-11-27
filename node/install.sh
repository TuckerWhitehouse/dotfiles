#!/usr/bin/env zsh

eval "$(fnm env)"

fnm install --lts
fnm default lts-latest
fnm use lts-latest

# Global CLIs (installed into the default Node version)
npm install --global cf # Cloudflare CLI; also installs it as `cloudflare`
