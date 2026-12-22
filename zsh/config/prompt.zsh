# Native zsh prompt approximating the fish tide v6 setup:
#   ╭─ pwd (cyan) git (green/yellow/blue)
#   ╰─ ❯ (green, red on failure)        status  duration>3s  jobs  user@host(ssh)  time
autoload -Uz vcs_info add-zsh-hook
zstyle ':vcs_info:*' enable git
zstyle ':vcs_info:git:*' check-for-changes true
zstyle ':vcs_info:git:*' stagedstr '%F{11}+%f'
zstyle ':vcs_info:git:*' unstagedstr '%F{11}!%f'
zstyle ':vcs_info:git:*' formats ' %F{10}%b%f%c%u%m'
zstyle ':vcs_info:git:*' actionformats ' %F{10}%b%f %F{9}%a%f%c%u%m'
zstyle ':vcs_info:git*+set-message:*' hooks git-untracked
+vi-git-untracked() {
  [[ -n $(git ls-files --others --exclude-standard --directory --no-empty-directory 2>/dev/null | head -1) ]] \
    && hook_com[misc]+='%F{12}?%f'
}

typeset -g _p_start _p_dur _p_venv
_p_preexec() { _p_start=$EPOCHREALTIME }
_p_precmd() {
  local -i ms=0
  [[ -n $_p_start ]] && ms=$(( (EPOCHREALTIME - _p_start) * 1000 ))
  _p_start=
  _p_dur=
  if (( ms >= 3000 )); then
    local -i s=$(( ms / 1000 ))
    (( s >= 60 )) && _p_dur="$(( s / 60 ))m $(( s % 60 ))s" || _p_dur="${s}s"
    _p_dur="%F{8}${_p_dur}%f "
  fi
  _p_venv=
  [[ -n $VIRTUAL_ENV ]] && _p_venv="%F{4}(${VIRTUAL_ENV:t})%f "
  vcs_info
}
zmodload zsh/datetime
add-zsh-hook preexec _p_preexec
add-zsh-hook precmd _p_precmd

setopt PROMPT_SUBST
_p_ctx='' ; [[ -n $SSH_CONNECTION ]] && _p_ctx=' %F{3}%n@%m%f'
PROMPT=$'%F{8}╭─%f %F{14}%(5~|…/%3~|%~)%f${vcs_info_msg_0_}\n%F{8}╰─%f %(?.%F{10}.%F{9})❯%f '
RPROMPT='%(?..%F{1}✘ %?%f )${_p_dur}%(1j.%F{6}✦%j%f .)${_p_venv}'"$_p_ctx"'%F{8}%*%f'
ZLE_RPROMPT_INDENT=0
