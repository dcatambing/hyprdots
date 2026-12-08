# ==========================================
# 1. PATH & ENVIRONMENT
# ==========================================
export PATH=$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH
export LANG=en_US.UTF-8
export EDITOR='vim'

# ==========================================
# 2. OH MY ZSH CONFIGURATION
# ==========================================
export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="bira"
COMPLETION_WAITING_DOTS="true"
plugins=(git zsh-syntax-highlighting zsh-autosuggestions)
source $ZSH/oh-my-zsh.sh

# ==========================================
# 3. ALIASES & FUNCTIONS
# ==========================================
alias zshconfig="vim ~/.zshrc"
alias srczsh="source ~/.zshrc"
alias path='echo -e ${PATH//:/\\n}'

# Better Defaults
alias ll="ls -lhaG"
alias la="ls -lAhG"
alias l="ls -CF"
alias ls="ls -G"

alias grep="grep --color=auto"
alias egrep="grep -E --color=auto"
alias fgrep="grep -F --color=auto"

alias df="df -h"
alias du="du -h"
alias free="free -h"

# Safer File Operations
alias cp="cp -i"
alias mv="mv -i"
alias rm="rm -i"
alias rmf="rm -rf -i"

# Better Navigation
alias ..="cd .."
alias ...="cd ../.."
alias ....="cd ../../.."
alias ~="cd ~"
alias -- -="cd -"

# Directory Listings
alias dus="du -sh"
alias duh="du -h -d 1"

# Better Defaults for Tools
alias mkdir="mkdir -pv"
alias wget="wget -c"
alias less="less -R"

# Quick Utilities
alias h="history"
alias c="clear"
alias q="exit"
alias path='echo "$PATH" | tr ":" "\n"'
alias hc="history -c"

# Create ZIP archives
alias zip='7z a -tzip'
alias zipmax='7z a -tzip -mx=9'
alias zipfast='7z a -tzip -mx=1'

# Extract ZIP archives
alias unzip='7z x'
alias unziphere='7z e'

# ==========================================
# 4. STARTUP
# ==========================================
fastfetch
