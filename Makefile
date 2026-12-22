# Installs the Homebrew packages and links every tool's config into place.
# Safe to run again: on a new Mac, and after each git pull.
setup:
# --no-upgrade: only install what is missing. Upgrade with brew upgrade.
	brew bundle --no-upgrade --file Brewfile
	./link.sh

# Pulls, applies the changes, and reloads tmux (it reads its config only at start).
# Karabiner rewrites karabiner.json, the usual reason a pull stops.
sync:
	git pull --ff-only || { echo "pull stopped. If karabiner.json is why: git diff karabiner/karabiner.json, then git checkout it (or commit it on the pushing Mac)"; exit 1; }
	$(MAKE) setup
	if tmux has-session 2>/dev/null; then tmux source-file "$$HOME/.config/tmux/tmux.conf"; fi
