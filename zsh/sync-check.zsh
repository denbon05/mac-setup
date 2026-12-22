# Tells a new shell when GitHub has mac-setup changes not pulled yet (sync-mac
# pulls them). zsh only and not executable: .zshrc runs aliases.zsh as a command.

_mac_setup_check() {
  local repo=~/Dev/mac-setup stamp=~/.cache/mac-setup-fetched
  [[ -d $repo/.git ]] || return

  # Fetch in the background at most once an hour, so the shell never waits.
  # BatchMode and GIT_TERMINAL_PROMPT: fail instead of asking for a passphrase.
  if [[ -z $(find $stamp -mmin -60 2>/dev/null) ]]; then
    mkdir -p ${stamp:h} && touch $stamp
    (GIT_TERMINAL_PROMPT=0 GIT_SSH_COMMAND='ssh -o BatchMode=yes -o ConnectTimeout=5' git -C $repo fetch --quiet >/dev/null 2>&1 &)
  fi

  # Compare with the last fetch, no network: news shows in the next new shell.
  local behind
  behind=$(git -C $repo rev-list --count HEAD..'@{u}' 2>/dev/null)
  if (( ${behind:-0} > 0 )); then
    print "mac-setup: $behind new commit(s) on GitHub, run sync-mac"
  fi
}

# Once, before the first prompt: output during .zshrc upsets the p10k instant prompt.
_mac_setup_check_once() {
  add-zsh-hook -d precmd _mac_setup_check_once
  _mac_setup_check
}
# Load the hook helper and register the one-shot check.
autoload -Uz add-zsh-hook
add-zsh-hook precmd _mac_setup_check_once
