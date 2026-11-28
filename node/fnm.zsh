export FNM_NODE_DIST_MIRROR=https://nodejs.org/dist
# On cd, switch to the closest .nvmrc/.node-version in this or a parent
# directory, and back to the default Node when there is none.
eval "$(fnm env --use-on-cd --version-file-strategy=recursive --log-level error)"

alias nvm="fnm" # Alias to nvm for muscle memory
alias npx="npx --yes"
alias tsx="npx tsx"

# Let corepack fetch the yarn/pnpm version a project pins without asking
export COREPACK_ENABLE_DOWNLOAD_PROMPT=0

# Run the Cloudflare CLI (~/.local/bin/cf) on the default Node, whatever
# version the current project pins.
alias cf="fnm exec --using=default $HOME/.local/bin/cf"
alias cloudflare=cf
