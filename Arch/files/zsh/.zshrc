# Sheldon plugin manager
(( $+commands[sheldon] )) && eval "$(sheldon source)"

unsetopt BEEP HIST_BEEP
zstyle ':completion:*' menu select

export EDITOR=vim
export GIT_EDITOR="$EDITOR"

# Aliases
alias k='kubectl'
alias vi='vim'

# Cached completions (regenerated when binary updates)
_load_cached_comp() {
  local cmd=$1 cache="${XDG_CACHE_HOME:-$HOME/.cache}/zsh/${cmd}.zsh"
  (( $+commands[$cmd] )) || return
  if [[ ! -s "$cache" || "$commands[$cmd]" -nt "$cache" ]]; then
    mkdir -p "${cache:h}"
    "$cmd" completion zsh >| "$cache"
  fi
  source "$cache"
}
_load_cached_comp kubectl
_load_cached_comp helm
unfunction _load_cached_comp

# Tool integrations
(( $+commands[fzf] )) && source <(fzf --zsh)
(( $+commands[mise] )) && eval "$(mise activate zsh)"
(( $+commands[starship] )) && eval "$(starship init zsh)"
