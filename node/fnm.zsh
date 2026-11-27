export FNM_NODE_DIST_MIRROR=https://nodejs.org/dist
eval "$(fnm env --use-on-cd --log-level error)"

alias nvm="fnm" # Alias to nvm for muscle memory
alias npx="npx --yes"

# Run the Cloudflare CLI (~/.local/bin/cf) on the default Node, whatever
# version the current project pins.
alias cf="fnm exec --using=default $HOME/.local/bin/cf"
alias cloudflare=cf
