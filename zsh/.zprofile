
eval "$(/opt/homebrew/bin/brew shellenv zsh)"

# --- Ported from fish config.fish / fish_user_paths (login-only env + PATH) ---
export GOPATH="$HOME/go"
export GOLANG_PROTOBUF_REGISTRATION_CONFLICT=warn
export PAGER='bat -p'
export MANPAGER="sh -c 'col -bx | bat -l man -p'"
export MANROFFOPT='-c'
export VIRTUAL_ENV_DISABLE_PROMPT=true

typeset -U path PATH
path=(
  /opt/homebrew/opt/gnu-sed/libexec/gnubin
  /opt/homebrew/opt/pnpm@10/bin
  $GOPATH/bin
  $path
)
export PATH
