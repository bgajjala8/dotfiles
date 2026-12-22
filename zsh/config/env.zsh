# Shell options, history, completion (fish-like defaults)
ZCACHE="$HOME/.cache/zsh"
[[ -d $ZCACHE ]] || mkdir -p "$ZCACHE"

# History: big and shared across sessions, like fish
HISTFILE="$HOME/.zsh_history"
HISTSIZE=50000
SAVEHIST=50000
setopt SHARE_HISTORY HIST_IGNORE_ALL_DUPS HIST_IGNORE_SPACE HIST_REDUCE_BLANKS \
       HIST_VERIFY EXTENDED_HISTORY

# Navigation / misc
setopt AUTO_CD AUTO_PUSHD PUSHD_IGNORE_DUPS PUSHD_SILENT INTERACTIVE_COMMENTS \
       EXTENDED_GLOB NO_BEEP
WORDCHARS=${WORDCHARS//[\/.-]}   # alt+backspace stops at / . - like fish

# Completion: menu select, case-insensitive, compinit cached (full check once a day)
typeset -U fpath
fpath=(/opt/homebrew/share/zsh/site-functions $fpath)
autoload -Uz compinit
_zcd="$ZCACHE/zcompdump"
if [[ -n $_zcd(#qN.mh+24) || ! -s $_zcd ]]; then
  compinit -d "$_zcd"
else
  compinit -C -d "$_zcd"
fi
unset _zcd
zstyle ':completion:*' menu select
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}' 'r:|[._-]=* r:|=*' 'l:|=* r:|=*'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS}
zstyle ':completion:*' use-cache on
zstyle ':completion:*' cache-path "$ZCACHE/compcache"
zstyle ':completion:*:descriptions' format '%F{8}-- %d --%f'
zmodload zsh/complist

# Keys: emacs mode, fish-style prefix history search on up/down,
# alt+left/right word jumps (Ghostty unbinds these so they reach the shell)
bindkey -e
autoload -Uz up-line-or-beginning-search down-line-or-beginning-search
zle -N up-line-or-beginning-search
zle -N down-line-or-beginning-search
bindkey '^[[A' up-line-or-beginning-search   '^[OA' up-line-or-beginning-search
bindkey '^[[B' down-line-or-beginning-search '^[OB' down-line-or-beginning-search
bindkey '^[[1;3D' backward-word '^[[1;3C' forward-word
bindkey '^[b' backward-word '^[f' forward-word
bindkey '^[[Z' reverse-menu-complete
