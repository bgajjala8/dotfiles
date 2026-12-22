# Solarized Osaka Dark: syntax colors ported from fish/conf.d/fish_frozen_theme.fish
# Loaded after zsh-syntax-highlighting (see plugins.zsh).
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#586e75'                 # fish_color_autosuggestion
typeset -gA ZSH_HIGHLIGHT_STYLES
ZSH_HIGHLIGHT_STYLES[command]='fg=#93a1a1'                   # fish_color_command
ZSH_HIGHLIGHT_STYLES[builtin]='fg=#93a1a1'
ZSH_HIGHLIGHT_STYLES[alias]='fg=#93a1a1'
ZSH_HIGHLIGHT_STYLES[function]='fg=#93a1a1'
ZSH_HIGHLIGHT_STYLES[precommand]='fg=#93a1a1'
ZSH_HIGHLIGHT_STYLES[hashed-command]='fg=#93a1a1'
ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#93a1a1'             # fish_color_keyword
ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#dc322f'             # fish_color_error
ZSH_HIGHLIGHT_STYLES[comment]='fg=#586e75'                   # fish_color_comment
ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#268bd2'          # fish_color_end
ZSH_HIGHLIGHT_STYLES[redirection]='fg=#6c71c4'               # fish_color_redirection
ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#657b83'    # fish_color_quote
ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#657b83'
ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#657b83'
ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#00a6b2'
ZSH_HIGHLIGHT_STYLES[back-double-quoted-argument]='fg=#00a6b2' # fish_color_escape
ZSH_HIGHLIGHT_STYLES[back-dollar-quoted-argument]='fg=#00a6b2'
ZSH_HIGHLIGHT_STYLES[globbing]='fg=#00a6b2'                  # fish_color_operator
ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=#00a6b2'
ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#839496'      # fish_color_option
ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#839496'
ZSH_HIGHLIGHT_STYLES[default]='fg=#839496'                   # fish_color_param
ZSH_HIGHLIGHT_STYLES[path]='fg=#839496,underline'            # fish_color_valid_path
ZSH_HIGHLIGHT_STYLES[assign]='fg=#839496'
# Completion menu (fish_pager_color_*)
zstyle ':completion:*:descriptions' format '%F{#B3A06D}-- %d --%f'
zstyle ':completion:*' list-colors ${(s.:.)LS_COLORS} 'ma=48;5;8'
