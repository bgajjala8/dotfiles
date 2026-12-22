# PATH is set in ~/.zprofile (login shells). Non-login interactive shells that
# didn't inherit it (e.g. launched from a non-login parent) load it here.
if [[ ! -o login ]] && (( ! ${path[(I)$HOME/go/bin]} )); then
  source "$HOME/.zprofile"
fi
