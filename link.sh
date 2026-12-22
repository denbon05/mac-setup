#!/bin/sh
# Links each tool's folder of this repo to the place the tool reads its config from.
set -eu

repo=$(cd "$(dirname "$0")" && pwd -P)
problem_count=0
last_created_link=""

# Creates the link only where nothing is in the way: whatever is already there
# may hold the only copy of some settings, so it is reported with the commands
# to look at it and move it aside. The test keeps mv from putting the target
# inside an existing target.old folder.
link() {
  source="$repo/$1"
  target="$2"
  if [ "$(readlink "$target")" = "$source" ]; then
    echo "ok      $target"
  elif [ -e "$target" ] || [ -L "$target" ]; then
    echo "in use  $target is already there. Compare it, move it aside, run make setup again:"
    echo "          diff -r -x .git $target $source"
    echo "          test -e $target.old && echo \"$target.old exists\" || mv $target $target.old"
    problem_count=$((problem_count + 1))
  else
    ln -s "$source" "$target"
    echo "linked  $target -> $source"
    last_created_link="$target"
  fi
}

mkdir -p "$HOME/.config"
link nvim "$HOME/.config/nvim"
link tmux "$HOME/.config/tmux"

link karabiner "$HOME/.config/karabiner"
# Karabiner keeps watching the folder it found when it started, so a new link
# needs a restart of its agent, whose name differs between Karabiner versions.
if [ "$last_created_link" = "$HOME/.config/karabiner" ]; then
  karabiner_agent=$(launchctl list | awk 'tolower($3) ~ /karabiner.console.user.server/ { print $3 }')
  if [ -z "$karabiner_agent" ]; then
    echo "note    no Karabiner agent in launchctl list: open Karabiner-Elements once, it reads the linked folder"
  elif launchctl kickstart -k "gui/$(id -u)/$karabiner_agent"; then
    echo "restart $karabiner_agent, to read the linked folder"
  else
    echo "failed  restart of $karabiner_agent: run launchctl kickstart -k gui/$(id -u)/$karabiner_agent"
    problem_count=$((problem_count + 1))
  fi
fi

# oh-my-zsh installs into ~/.oh-my-zsh and refuses a folder that already exists,
# so this script leaves creating it to the installer.
if [ -d "$HOME/.oh-my-zsh/custom" ]; then
  link zsh/aliases.zsh "$HOME/.oh-my-zsh/custom/aliases.zsh"
  link zsh/sync-check.zsh "$HOME/.oh-my-zsh/custom/mac-setup-sync.zsh"
else
  echo "missing ~/.oh-my-zsh: install oh-my-zsh, then run make setup again:"
  echo '          sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"'
  problem_count=$((problem_count + 1))
fi

if [ "$problem_count" -gt 0 ]; then
  echo "$problem_count problem(s) above, left as they were"
  exit 1
fi
