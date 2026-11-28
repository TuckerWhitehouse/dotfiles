# Static equivalent of `eval "$(/opt/homebrew/bin/brew shellenv)"` for Apple
# silicon, so a new shell doesn't have to start Ruby. Regenerate with
# `brew shellenv` if Homebrew ever changes what it exports.
export HOMEBREW_PREFIX="/opt/homebrew"
export HOMEBREW_CELLAR="$HOMEBREW_PREFIX/Cellar"
export HOMEBREW_REPOSITORY="$HOMEBREW_PREFIX"
path=("$HOMEBREW_PREFIX/bin" "$HOMEBREW_PREFIX/sbin" $path)
fpath=("$HOMEBREW_PREFIX/share/zsh/site-functions" $fpath)
export MANPATH="$HOMEBREW_PREFIX/share/man${MANPATH+:$MANPATH}:"
export INFOPATH="$HOMEBREW_PREFIX/share/info:${INFOPATH:-}"

# ~/.local/bin: uv tools and global npm packages (see node/install.sh)
export PATH="./bin:$ZSH/bin:$HOME/.local/bin:$PATH"
