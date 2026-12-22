# AGENTS.md

Each folder is one tool's live config: `make setup` links it into the place the tool reads (the list is in `link.sh`), so a file saved here changes the running setup at once. The personal Mac pushes; the work Mac only pulls and runs `make sync`.

- The repo is public, and nvim, tmux and Karabiner are the same on both Macs. Shell settings that are private or true of one Mac go in `~/.oh-my-zsh/custom/local.zsh`, outside the repo.
- Every new config line gets a plain-English comment on why it is there. In `karabiner.json`, which holds no comments, each rule's `description` says it.
- A tool the config needs goes in `Brewfile`, with a comment on what uses it.
- Try a change in an isolated copy before it lands here:
  - nvim: point `XDG_CONFIG_HOME`, `XDG_DATA_HOME`, `XDG_STATE_HOME` and `XDG_CACHE_HOME` into a temporary folder, with the config at `$XDG_CONFIG_HOME/nvim`.
  - tmux: start a server of its own, `tmux -L test -f tmux/tmux.conf new-session -d`, and stop it with `tmux -L test kill-server`.
  - Karabiner: check the edited copy with `python3 -m json.tool`, since Karabiner loads `karabiner.json` as soon as it is saved.

## nvim

- A key change updates `nvim/CHEATSHEET.md`, following the conventions at its top.

## zsh

- A `.zshrc` line may run `aliases.zsh` as a command, through sh: it holds only POSIX code. zsh-only code goes in its own non-executable file.

## karabiner

- Karabiner-Elements rewrites `karabiner.json` itself when a setting changes in its window, so its formatting is the one to keep.
- It needs the whole folder linked: with a link to `karabiner.json` alone it stops reloading changes.
