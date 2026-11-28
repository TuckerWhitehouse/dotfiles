alias npx="npx --yes"
alias tsx="npx tsx"

# Let corepack fetch the yarn/pnpm version a project pins without asking
export COREPACK_ENABLE_DOWNLOAD_PROMPT=0

# mise installs cf once, but it runs on the current Node, and cf needs a newer
# one than some projects pin. Always run it on the LTS.
alias cf="mise exec node@lts -- cf"
alias cloudflare=cf
