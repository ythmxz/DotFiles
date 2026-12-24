# Starship
eval "$(starship init zsh)"

# Zinit
ZINIT_HOME="${XDG_DATA_HOME:-${HOME}/.local/share}/zinit/zinit.git"
[ ! -d "$ZINIT_HOME" ] && mkdir -p "$(dirname "$ZINIT_HOME")"
[ ! -d "$ZINIT_HOME/.git" ] && git clone https://github.com/zdharma-continuum/zinit.git "$ZINIT_HOME"
source "${ZINIT_HOME}/zinit.zsh"

# Plugins
zinit light zsh-users/zsh-syntax-highlighting
zinit light zsh-users/zsh-completions
zinit light zsh-users/zsh-autosuggestions

# Completions
autoload -U compinit && compinit

zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'
zstyle ':completion:*' list-colors "${(s.:.)LS_COLORS}"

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

# Keybindings
bindkey -e
bindkey '^p' history-search-backward
bindkey '^n' history-search-forward

# Aliases
alias up='dms system update'

alias ls='eza -F auto --group-directories-first'
alias la='eza -F auto -a --group-directories-first'
alias lt='eza -T -L 2 -F auto --group-directories-first'
alias ll='eza -l -F auto -a --group-directories-first -h -b --total-size --time-style long-iso'

alias cat='bat'
alias grep='rg'
alias yless="jless --yaml"

alias ff='fastfetch'
alias ffa='fastfetch --config all.jsonc'
alias ffw='fastfetch --watch'
alias of='onefetch'

alias -s c='$EDITOR'
alias -s cpp='$EDITOR'
alias -s cs='$EDITOR'
alias -s java='$EDITOR'
alias -s py='$EDITOR'
alias -s rs='$EDITOR'
alias -s lua='$EDITOR'
alias -s js='$EDITOR'
alias -s ts='$EDITOR'
alias -s tsx='$EDITOR'

alias -s kdl='$EDITOR'
alias -s toml='$EDITOR'

alias -s json='jless'
alias -s jsonc='jless'
alias -s yaml='jless --yaml'

alias -s txt='bat'
alias -s md='bat'

alias -s jpg='loupe'
alias -s png='loupe'
alias -s gif='loupe'

alias -s mp3='vlc'
alias -s wav='vlc'

alias -s mp4='vlc'
alias -s mkv='vlc'

# Shell integrations
eval "$(zoxide init --cmd cd zsh)"

# Transient prompt do Starship (colapsa prompts anteriores para 'λ' com as cores do starship.toml)
autoload -Uz add-zle-hook-widget
_starship_transient_prompt() {
  local saved_prompt="$PROMPT"
  local saved_rprompt="$RPROMPT"
  PROMPT='%(?.%F{magenta}λ%f .%F{red}λ%f )'
  RPROMPT=''
  zle .reset-prompt
  PROMPT="$saved_prompt"
  RPROMPT="$saved_rprompt"
}
add-zle-hook-widget zle-line-finish _starship_transient_prompt

# Yazi shell wrapper (muda o diretório atual ao sair com 'q'; 'Q' sai sem mudar)
function y() {
  local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
  command yazi "$@" --cwd-file="$tmp"
  if cwd="$(command cat -- "$tmp")" && [ -n "$cwd" ] && [ "$cwd" != "$PWD" ]; then
    builtin cd -- "$cwd"
  fi
  rm -f -- "$tmp"
}

# Python virtual environment hook (suporta subdiretórios do projeto e não conflita com zoxide)
autoload -Uz add-zsh-hook
_auto_venv() {
  local dir="$PWD"
  local found=""

  while [[ "$dir" != "/" ]]; do
    if [[ -f "$dir/.venv/bin/activate" ]]; then
      found="$dir/.venv"
      break
    elif [[ -f "$dir/venv/bin/activate" ]]; then
      found="$dir/venv"
      break
    fi
    dir="${dir:h}"
  done

  if [[ -n "$found" ]]; then
    if [[ "$VIRTUAL_ENV" != "$found" ]]; then
      source "$found/bin/activate"
    fi
  elif [[ -n "$VIRTUAL_ENV" ]]; then
    deactivate
  fi
}
add-zsh-hook chpwd _auto_venv
_auto_venv

# Environment
export EDITOR="hx"
export VISUAL="hx"

# PATH (sem entradas duplicadas)
typeset -U path
path=(
  "$HOME/.local/bin"      # Antigravity CLI (agy), binários do usuário
  "$HOME/.local/scripts"
  "$HOME/.cargo/bin"
  $path
)

# GodotHub / GOLEM
[[ -d "$HOME/.local/share/Ryko.GodotHub/bin" ]] && path=("$HOME/.local/share/Ryko.GodotHub/bin" $path)

# butler (gerenciado pelo app oficial do itch.io)
if [[ -r "$HOME/.config/itch/broth/butler/.chosen-version" ]]; then
  _butler_dir="$HOME/.config/itch/broth/butler/versions/$(<"$HOME/.config/itch/broth/butler/.chosen-version")"
  [[ -d "$_butler_dir" ]] && path=("$_butler_dir" $path)
  unset _butler_dir
fi
