#!/bin/sh
#
# Node and global npm CLIs, via mise. Writes ~/.config/mise/config.toml
# (a plain local file, like ~/.npmrc). Rerun to update.

# Projects' .nvmrc / .node-version files pick their Node (closest one up the tree)
mise settings set idiomatic_version_file_enable_tools node

# The default Node, plus CLIs installed once rather than per Node version:
#   cf               Cloudflare CLI (npm only); see the alias in node.zsh
#   corepack         pnpm/yarn at the version each project's packageManager
#                    pins (Node 25+ no longer bundles it)
#   @playwright/cli  browser automation
mise use --global node@lts npm:cf npm:corepack npm:@playwright/cli
mise upgrade --yes

# A plain `npm install -g` goes to ~/.local (bin/ is on PATH) instead of the
# current Node's folder, so those survive Node upgrades too.
mise exec -- npm config set prefix "$HOME/.local"
