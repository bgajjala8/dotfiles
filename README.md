# dotfiles

Fish shell and Ghostty config for macOS.

No install script. The files are just stored here, copy them where they need to go.

## Layout

```
fish/       ~/.config/fish
ghostty/    ~/Library/Application Support/com.mitchellh.ghostty
```

## Fish

`config.fish` sets up PATH, Go env and the direnv hook.

Plugins are managed with [fisher](https://github.com/jorgebucaran/fisher) and listed in
`fish_plugins`:

- [tide](https://github.com/IlanCosman/tide) v6 for the prompt
- [z](https://github.com/jethrokuan/z) for directory jumping
- [fzf.fish](https://github.com/PatrickF1/fzf.fish) for fuzzy search bindings

The whole tide prompt config lives in `fish_variables`, which is why that file is
committed. `conf.d/` holds the per-plugin startup snippets.

`functions/` and `completions/` contain plugin files alongside my own. Mine are `ll`,
`lla` and the `copilot` completions. Theme is `solarized_osaka_dark`.

## Ghostty

Everforest Dark Hard with a custom palette, PlemolJP at 12pt, blinking block cursor,
0.9 opacity with blur. `alt+left` and `alt+right` are unbound so they reach the shell.

## Setting up a new machine

```sh
mkdir -p ~/.config/fish
cp -R fish/ ~/.config/fish/

mkdir -p ~/Library/"Application Support"/com.mitchellh.ghostty
cp ghostty/config ~/Library/"Application Support"/com.mitchellh.ghostty/config
```

The plugin files are included, so the prompt works right after copying. To manage them
with fisher from then on:

```fish
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source
fisher update
```

Needs `direnv`, `fzf`, `fd`, `bat`, `gnu-sed` and the PlemolJP font installed.

## Note

Work paths are stripped out of the copies here, so `config.fish` and `fish_variables`
differ a little from what is actually on my machine.
