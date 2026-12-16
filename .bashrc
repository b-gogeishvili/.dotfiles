[[ $- != *i* ]] && return

PATH="$HOME/.local/bin:$HOME/.devcontainers/bin:$PATH"

if [[ "$(uname -s)" == "Darwin" ]]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"

    export PATH="$HOME/bin:/usr/local/bin:$HOME/dotfiles/scripts:$PATH"
    export XDG_CONFIG_HOME="$HOME/.config"

    # Keep Bash history separate from Zsh history.
    HISTFILE="$HOME/.bash_history"
    HISTSIZE=1000
    HISTFILESIZE=1000
    shopt -s histappend
    set -o vi

    alias ls='ls -G'
    alias v='nvim'
    alias sv='sudo nvim'
    alias ll='ls -alF'
    alias la='ls -A'
    alias l='ls -CF'

    alias zt='cd "$HOME/Documents/zettelkasten"'
    alias ws='cd "$HOME/workspace"'
    alias p='cd "$HOME/personal"'
    alias k='kubectl'

    source "$HOME/.fudo_function.sh"

    # Optional: enable kubectl completion; adds startup work.
    # source <(kubectl completion bash)
fi

eval "$(starship init bash)"

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias rw='systemctl --user restart waybar'
alias rhw='systemctl --user restart hyprpaper'
alias rdns='sudo systemctl restart systemd-resolved'

alias ws='cd ~/Workspace/'

alias v="nvim"
alias sv="sudo nvim"

alias ll="ls -alF"
alias la="ls -A"
alias l="ls -CF"


### MANAGED BY RANCHER DESKTOP START (DO NOT EDIT)
export PATH="/Users/bgogeishvili/.rd/bin:$PATH"
### MANAGED BY RANCHER DESKTOP END (DO NOT EDIT)
