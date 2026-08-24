# If you come from bash you might have to change your $PATH.
# export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH

# Path to your Oh My Zsh installation.
export ZSH="$HOME/.oh-my-zsh"

# Set name of the theme to load --- if set to "random", it will
# load a random theme each time Oh My Zsh is loaded, in which case,
# to know which specific one was loaded, run: echo $RANDOM_THEME
# See https://github.com/ohmyzsh/ohmyzsh/wiki/Themes
ZSH_THEME="af-magic"

plugins=(git zsh-autosuggestions zsh-syntax-highlighting sudo history)


source $ZSH/oh-my-zsh.sh

# User configuration

eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv zsh)"

export FPATH="~/.config/eza/completions/zsh:$FPATH"

# Arrow keys → normal history navigation
bindkey '^[[A' up-line-or-history
bindkey '^[[B' down-line-or-history


# Alias
alias eza="eza --icons --group-directories-first --git"

# Use eza instead of ls
alias ls="eza --icons --group-directories-first"
alias ll="eza -lah --icons --group-directories-first"
alias la="eza -a --icons"
alias l="eza -1 --icons"

# Tree view (limited depth)
alias lt="eza --tree --level=3 --icons"
alias lta="eza --tree --level=3 -a --icons"

# Git-related (since you use git plugin, keep short)
alias gs="git status"
alias ga="git add"
alias gc="git commit"
alias gp="git push"
alias gl="git pull"

# Navigation
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."

# Safer file operations
alias cp="cp -i"
alias mv="mv -i"
alias rm="rm -i"

# batcat as cat replacement (Ubuntu naming)
alias cat="batcat --style=plain"
alias bat="batcat"

# Quick file preview
alias less="batcat"

# System shortcuts
alias cls="clear"
alias h="history"
alias j="jobs -l"

# Disk usage
alias du="du -h"
alias df="df -h"

# Show PATH nicely
alias path='echo -e ${PATH//:/\\n}'


sudo-command-line() {
    [[ -z $BUFFER ]] && zle up-history
    if [[ $BUFFER == sudo\ * ]]; then
        LBUFFER="${LBUFFER#sudo }"
    else
        LBUFFER="sudo $LBUFFER"
    fi
}
zle -N sudo-command-line
bindkey "^[s" sudo-command-line

source /opt/ros/humble/setup.zsh
export PATH="$PATH:$HOME/.local/bin"


export EUFS_MASTER=$HOME/eufs/eufs-master/src
export EUFS_CLI_HOME=$HOME/eufs/eufs_cli


export TRIGGER_SECRET=BRT_simu227

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"

