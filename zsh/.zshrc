# ~/.zshrc -- interactive zsh. Modules live in ~/.config/zsh (ported from fish).
ZDOTCFG="$HOME/.config/zsh"
for _f in env path aliases functions prompt plugins; do
  [[ -r "$ZDOTCFG/$_f.zsh" ]] && source "$ZDOTCFG/$_f.zsh"
done
unset _f
