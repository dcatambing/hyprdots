# /* --- Zsh Configuration --- */

# /* --- 1. Environment --- */

export PATH="$HOME/bin:$HOME/.local/bin:/usr/local/bin:$PATH"
export LANG="en_US.UTF-8"
export EDITOR="vim"
export VISUAL="vim"

# /* --- 2. Oh My Zsh --- */

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="bira"
COMPLETION_WAITING_DOTS="true"

plugins=(
    git
    common-aliases
    aliases
    sudo
    extract
    zsh-syntax-highlighting
)

source "$ZSH/oh-my-zsh.sh"

# /* --- 3. Aliases --- */

alias c="clear"
alias hc="history -c"

# /* --- 4. Startup --- */

fastfetch
