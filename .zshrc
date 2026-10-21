export EDITOR="hx"
export VISUAL="hx"

export PATH=$PATH:/home/yuri/.local/bin
export DMS_PRIVESC=sudo

# Configure Zinit
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d $ZINIT_HOME ] && mkdir -p "$(dirname $ZINIT_HOME)"
[ ! -d $ZINIT_HOME/.git ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

# Add zsh plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions

# Load completions
autoload -U compinit && compinit

# OhMyPosh
eval "$(oh-my-posh init zsh --config $HOME/.config/ohmyposh/config.toml)"

# Keybindings
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# History
HISTSIZE=5000
HISTFILE=~/.zsh_history

SAVEHIST=$HISTSIZE
HISTDUP=erase

setopt appendhistory
setopt sharehistory
setopt hist_ignore_space
setopt hist_ignore_all_dups
setopt hist_save_no_dups
setopt hist_ignore_dups
setopt hist_find_no_dups

# Completion styling
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

# Aliases
alias ls='eza'
alias ll='eza -alF'
alias la='eza -A'
alias l='eza -CF'
alias cat='bat'
alias grep='rg'
alias yless="jless --yaml"

alias ff='fastfetch'

alias -s c='$EDITOR'
alias -s cpp='$EDITOR'
alias -s java='$EDITOR'
alias -s py='$EDITOR'
alias -s rs='$EDITOR'

alias -s kdl='$EDITOR'

alias -s json='jless'
alias -s jsonc='jless'
alias -s yaml='jless --yaml'

alias -s txt='bat'
alias -s md='bat'

alias -s jpg='loupe'
alias -s png='loupe'
alias -s mp3='vlc'
alias -s mp4='vlc'

# Shell integrations
eval "$(zoxide init --cmd cd zsh)"

# Python virtual environment hook
chpwd() {
  if [[ -d .venv ]]; then
    source .venv/bin/activate
  elif [[ -d venv ]]; then
    source venv/bin/activate
  elif [[ -n "$VIRTUAL_ENV" ]]; then
    deactivate
  fi
}

clear-keep-buffer() {
  zle clear-screen
}
zle -N clear-keep-buffer
bindkey '^Xl' clear-keep-buffer

copy-command() {
  echo -n $BUFFER | wl-copy
  zle -M "Copied to clipboard"
}
zle -N copy-command
bindkey '^Xc' copy-command

function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd"
	command rm -f -- "$tmp"
}


# Added by Antigravity CLI installer
export PATH="/home/yuri/.local/bin:$PATH"
export _JAVA_AWT_WM_NONREPARENTING=1

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && \. "$NVM_DIR/nvm.sh"  # This loads nvm
[ -s "$NVM_DIR/bash_completion" ] && \. "$NVM_DIR/bash_completion"  # This loads nvm bash_completion
