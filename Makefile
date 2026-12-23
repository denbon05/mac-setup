# Installs and upgrades the Homebrew packages and links every tool's config into
# place. Safe to run again.
.PHONY: setup sync
setup:
	brew bundle --file Brewfile
	./link.sh

# Brings this Mac to the latest main, whatever branch is checked out. Karabiner
# rewrites karabiner.json, the usual reason a pull stops. tmux reads its config
# only at start, so a running one is told to read it again. Neovim opens only
# when its plugins differ from the lockfile, to list the changes: :w applies them.
sync:
	@git pull --ff-only origin main || { echo "The pull stopped, git's reason is above. If it is karabiner.json, drop Karabiner's change and sync again: git checkout karabiner/karabiner.json"; exit 1; }
	$(MAKE) setup
	if tmux has-session 2>/dev/null; then tmux source-file "$$HOME/.config/tmux/tmux.conf"; fi
	nvim -l nvim/check-plugins.lua || nvim "+packupdate ++lockfile"
