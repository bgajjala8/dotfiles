# dotfiles

zsh, Ghostty, herdr, git and Claude Code config for macOS. The old fish config is
kept in `fish/` for reference.

No install script. The files are just stored here, copy them where they need to go.

## Layout

```
zsh/.zshrc          ~/.zshrc
zsh/.zprofile       ~/.zprofile
zsh/config/         ~/.config/zsh
ghostty/config      ~/Library/Application Support/com.mitchellh.ghostty/config.ghostty
ghostty/themes/     ~/.config/ghostty/themes
herdr/config.toml   ~/.config/herdr/config.toml
git/gitconfig       ~/.gitconfig
lazygit/config.yml  ~/Library/Application Support/lazygit/config.yml
claude/settings.json ~/.claude/settings.json
claude/mods/        Claude Code mods (todo-panel, spell-fix)
fish/               ~/.config/fish (old, not in use)
```

## zsh

Ported from the fish setup. No framework, starts in about 30 ms.

`.zshrc` sources the files in `~/.config/zsh/`:

- `env.zsh`: history, options, completion
- `path.zsh`, `aliases.zsh`, `functions.zsh`
- `prompt.zsh`: two-line prompt rebuilt from tide (dir, git, `❯`, exit code, run time, clock)
- `plugins.zsh`: direnv, zoxide (`z`, `zi`, `zo`), fzf with fzf.fish-style keys,
  zsh-autosuggestions, zsh-syntax-highlighting
- `theme.zsh`: Solarized Osaka Dark syntax colors from the fish theme. Off by
  default, since it is made for a dark background.

## Ghostty

PaperColor Light (terminal version) at 15pt with thicker strokes, 15% taller cells and
extra padding, which is easier to read with astigmatism. 0.9 opacity with blur,
blinking block cursor, zsh shell integration, left Option as Alt. `alt+left` and
`alt+right` are unbound so they reach the shell.

`themes/PaperColor Light Terminal` uses the NLKNguyen/papercolor-theme light colors,
with palette 0/7/8/15 put back in their black/white roles so terminal apps read well.

## herdr

`theme.name = "terminal"`, so herdr uses Ghostty's colors.

## git

delta as the pager (line numbers, navigate), zdiff3 conflicts. lazygit also renders
diffs with delta.

## Claude Code

- `settings.json`: theme plus the herdr SessionStart hook. The hook script itself is
  managed by herdr: run `herdr integration install claude` instead of copying it.
- `mods/todo-panel`: a To-Do pane for `~/todo.md`. `/todo <text>`, `/todo done 3`,
  `/todo undo 3`, `/todo remove 3`, `/todo close`.
- `mods/spell-fix`: fixes spelling in a prompt before it sends. `/spell on|off`.

`settings.json` loads both mods in every session through `env.CLAUDE_CODE_PLUGIN_DIRS`, which points at `~/code/dotfiles/claude/mods/`, so clone this repo to `~/code/dotfiles`.

## Setting up a new machine

```sh
brew install git-delta lazygit direnv fzf fd bat gnu-sed zoxide \
  zsh-autosuggestions zsh-syntax-highlighting

cp zsh/.zshrc zsh/.zprofile ~/
mkdir -p ~/.config/zsh && cp zsh/config/*.zsh ~/.config/zsh/

mkdir -p ~/Library/"Application Support"/com.mitchellh.ghostty ~/.config/ghostty/themes
cp ghostty/config ~/Library/"Application Support"/com.mitchellh.ghostty/config.ghostty
cp ghostty/themes/* ~/.config/ghostty/themes/

mkdir -p ~/.config/herdr && cp herdr/config.toml ~/.config/herdr/
cp git/gitconfig ~/.gitconfig
mkdir -p ~/Library/"Application Support"/lazygit && cp lazygit/config.yml ~/Library/"Application Support"/lazygit/
mkdir -p ~/.claude && cp claude/settings.json ~/.claude/
```
