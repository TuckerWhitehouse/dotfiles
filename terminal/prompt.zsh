# Prompt: a blank line, the current folder, the git branch with * for unstaged
# and + for staged changes (and any rebase/merge in progress), then ›
autoload -Uz add-zsh-hook vcs_info

zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' check-for-changes true
zstyle ':vcs_info:git:*' unstagedstr '*'
zstyle ':vcs_info:git:*' stagedstr '+'
zstyle ':vcs_info:git:*' formats ' on %F{green}%b%f%F{red}%u%c%f'
zstyle ':vcs_info:git:*' actionformats ' on %F{green}%b%f %F{yellow}%a%f%F{red}%u%c%f'

add-zsh-hook precmd vcs_info

setopt PROMPT_SUBST
PROMPT=$'\n%B%F{cyan}%1~%f%b${vcs_info_msg_0_}\n› '
