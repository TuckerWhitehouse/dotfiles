export FNM_NODE_DIST_MIRROR=https://nodejs.org/dist
eval "$(fnm env --use-on-cd --log-level error)"

alias nvm="fnm" # Alias to nvm for muscle memory
# npx runs on the default Node (latest LTS), whatever version the current
# project pins; use `command npx` for the project's own Node.
alias npx="fnm exec --using=default npx --yes"
alias tsx="npx tsx"

# Let corepack fetch the yarn/pnpm version a project pins without asking
export COREPACK_ENABLE_DOWNLOAD_PROMPT=0

# Run the Cloudflare CLI (~/.local/bin/cf) on the default Node, whatever
# version the current project pins.
alias cf="fnm exec --using=default $HOME/.local/bin/cf"
alias cloudflare=cf
