# Installs the Homebrew packages and links every tool's config into place.
# Safe to run again: on a new Mac, and after each git pull.
.PHONY: setup
setup:
	brew bundle --file Brewfile
	./link.sh
