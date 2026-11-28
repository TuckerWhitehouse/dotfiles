# Colors in `ls`
export CLICOLOR=true
export LSCOLORS="exfxcxdxbxegedabagacad"

# History: 10k entries, shared between open shells as you go, with timestamps
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt EXTENDED_HISTORY
setopt HIST_IGNORE_ALL_DUPS # keep only the newest copy of a repeated command
setopt HIST_REDUCE_BLANKS
setopt HIST_VERIFY          # `!!` and friends fill the line instead of running

setopt NO_HUP           # closing the terminal doesn't kill background jobs
setopt NO_LIST_BEEP
setopt COMPLETE_IN_WORD # complete from the cursor, not just the end of a word
setopt IGNORE_EOF       # ctrl-D doesn't close the shell

# Forward-delete key
bindkey '^[[3~' delete-char
bindkey '^?' backward-delete-char
