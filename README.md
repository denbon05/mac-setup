# mac-setup

The setup of my Macs: Neovim, tmux, Karabiner-Elements and zsh aliases, and the Homebrew packages they need. One Mac pushes changes, the others pull them.

## Setup

Needs [Homebrew](https://brew.sh) and [oh-my-zsh](https://ohmyz.sh). On a new Mac:

```sh
git clone git@github.com:denbon05/mac-setup.git ~/Dev/mac-setup
cd ~/Dev/mac-setup && make setup
```

To get the changes from the other Mac, run `sync-mac` in any folder. It pulls `main`, runs `make setup`, reloads tmux, and opens Neovim if its plugins need another version: `:w` there applies the list.

`make setup` installs and upgrades everything in `Brewfile` and links each tool's folder where the tool reads it: `nvim`, `tmux` and `karabiner` into `~/.config`, `zsh/aliases.zsh` into `~/.oh-my-zsh/custom`. When something is in the way, it changes nothing there and prints the commands to look at it and move it aside.

The repo is public, and nvim, tmux and Karabiner are the same on both Macs. Shell settings for one Mac only go in `~/.oh-my-zsh/custom/local.zsh`, outside the repo: oh-my-zsh loads it after `aliases.zsh`. The terminals differ too (iTerm2 and Ghostty on the work Mac, Rex on the personal one), so their settings stay outside.

## Karabiner

Caps Lock works as `Ctrl` when held with another key and as `Esc` when tapped alone, and Esc turns Caps Lock on and off. On a new Mac, open Karabiner-Elements once and allow what macOS asks for: its driver extension and Input Monitoring. Leave macOS's own Modifier Keys setting at its defaults, so the two don't remap the same key.

Karabiner rewrites `karabiner.json` when a setting changes in its window. If `sync-mac` then stops on the Mac that only pulls, drop that change in `~/Dev/mac-setup` and sync again: `git checkout karabiner/karabiner.json`.

Neovim has its own notes: [nvim/README.md](nvim/README.md).
