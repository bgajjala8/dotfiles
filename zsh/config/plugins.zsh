# Tool inits + plugins. Init scripts are cached and regenerated when the tool updates.
_cache_init() {  # _cache_init <name> <cmd...>
  local bin=${commands[$2]} out="$ZCACHE/init-$1.zsh"
  [[ -n $bin ]] || return
  if [[ ! -s $out || $bin -nt $out ]]; then
    "${@:2}" >| "$out" 2>/dev/null
  fi
  source "$out"
}

# direnv (fish: direnv hook fish)
_cache_init direnv direnv hook zsh

# zoxide replaces the fish z plugin: z <dir>, zi (interactive), zo (open in Finder)
_cache_init zoxide zoxide init zsh

# fzf (replaces fzf.fish): ctrl-t files, ctrl-r history, alt-c cd
export FZF_DEFAULT_COMMAND='fd --type f --hidden --follow --exclude .git'
export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
export FZF_CTRL_T_OPTS="--preview 'bat --color=always --style=numbers --line-range=:300 {}'"
export FZF_ALT_C_COMMAND='fd --type d --hidden --follow --exclude .git'
export FZF_ALT_C_OPTS="--preview 'ls -G {} | head -100'"
[[ -t 0 ]] && _cache_init fzf fzf --zsh
# fzf.fish-style extra bindings: ctrl-alt-f files, ctrl-alt-l git log,
# ctrl-alt-s git status, ctrl-alt-p processes
zle -N _fzf_git_log_widget
zle -N _fzf_git_status_widget
zle -N _fzf_processes_widget
(( $+widgets[fzf-file-widget] )) && bindkey '^[^F' fzf-file-widget
bindkey '^[^L' _fzf_git_log_widget
bindkey '^[^S' _fzf_git_status_widget
bindkey '^[^P' _fzf_processes_widget

# copilot completions (if copilot gets installed)
(( $+commands[copilot] )) && _cache_init copilot copilot completion zsh

unfunction _cache_init

# Fish-style autosuggestions (accept with right arrow / ctrl-e)
ZSH_AUTOSUGGEST_STRATEGY=(history completion)
ZSH_AUTOSUGGEST_BUFFER_MAX_SIZE=40
ZSH_AUTOSUGGEST_MANUAL_REBIND=1
source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# Syntax highlighting -- must be last
source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh

# Theme colors (Solarized Osaka Dark from fish)
# source ${0:A:h}/theme.zsh   # Osaka Dark colors, off: made for a dark background
