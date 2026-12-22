# zo: open a zoxide match in Finder (replaces the fish z plugin's `zo`)
zo() {
  local dir
  dir=$(zoxide query -- "$@") || return
  open "$dir"
}

# fzf widgets ported from fzf.fish (fd + bat previews)
_fzf_git_log_widget() {
  git rev-parse --git-dir &>/dev/null || return
  local sel
  sel=$(git log --no-show-signature --color=always \
          --format='%C(bold blue)%h%C(reset) - %C(cyan)%ad%C(reset) %C(yellow)%d%C(reset) %C(normal)%s%C(reset)  %C(dim normal)[%an]%C(reset)' \
          --date=short |
        fzf --ansi --multi --tiebreak=index --prompt='Git Log> ' \
            --preview='git show --color=always --stat --patch {1}') || { zle reset-prompt; return; }
  local hashes=(${(f)"$(print -r -- $sel | awk '{print $1}')"})
  LBUFFER+="${(j: :)hashes}"
  zle reset-prompt
}
_fzf_git_status_widget() {
  git rev-parse --git-dir &>/dev/null || return
  local sel
  sel=$(git -c color.status=always status --short |
        fzf --ansi --multi --prompt='Git Status> ' --nth='2..' \
            --preview='git diff --color=always HEAD -- {-1} | head -500') || { zle reset-prompt; return; }
  local files=(${(f)"$(print -r -- $sel | cut -c4-)"})
  LBUFFER+="${(j: :)${(q)files}}"
  zle reset-prompt
}
_fzf_processes_widget() {
  local sel
  sel=$(ps -A -opid,command | fzf --multi --header-lines=1 --prompt='Processes> ') || { zle reset-prompt; return; }
  local pids=(${(f)"$(print -r -- $sel | awk '{print $1}')"})
  LBUFFER+="${(j: :)pids}"
  zle reset-prompt
}
