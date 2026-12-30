# .bashrc

# Source global sefinitions
if [ -f /etc/bashrc ]; then
    . /etc/bashrc
fi

# User specific environment
if ! [[ "$PATH" =~ "$HOME/.local/bin:$HOME/bin:" ]]; then
    PATH="$HOME/.local/bin:$HOME/bin:$PATH"
fi
export PATH

# Uncomment the following line if you don't like systemctl's auto-paging feature:
# export SYSTEMD_PAGER=

# User specific aliases and functions
if [ -d ~/.bashrc.d ]; then
    for rc in ~/.bashrc.d/*; do
        if [ -f "$rc" ]; then
            . "$rc"
        fi
    done
fi
unset rc
eval "$(mise activate bash)"

# ----- Basics -----

export EDITOR=vim
export VISUAL=vim

# bind fails in non-interactive shells
if [[ $- == *i* ]]; then
    bind 'set completion-ignore-case on' 2>/dev/null
fi

HISTCONTROL=ignoredups:erasedups
HISTSIZE=10000
HISTFILESIZE=20000

export HISTTIMEFORMAT='%Y-%m-%d %H:%M:%S '

# Write history after every command, not only on exit
shopt -s histappend
PROMPT_COMMAND='history -a'

# Do not exit on an accidental Ctrl-D
export IGNOREEOF=3

export LESS='-RFiX'

export GREP_OPTIONS='--color=auto'

# Global npm install location
# export PATH="$HOME/.npm-global/bin:$PATH"

source /usr/share/fzf/shell/key-bindings.bash

# ----- Aliases -----

# util
alias brc='source ~/.bashrc'

# ls
alias ls='ls --color=auto'
alias ll='ls -lh'
alias la='ls -A'
alias lla='ls -Alh'

# git
alias gs='git status'
alias gc='git commit'
alias gd='git diff'

# cd
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# VSCode
function codeinsiders() {
    /usr/bin/code-insiders "$@"
}
alias code='codeinsiders'
alias update-vscode='sudo dnf update -y code-insiders'

# atuin: takes Ctrl-R from fzf (fzf keeps Ctrl-T / Alt-C). Must come after fzf.
eval "$(atuin init bash --disable-up-arrow)"

# ----- Shell enhancements (must be at the end) -----
eval "$(zoxide init bash --cmd cd)"

