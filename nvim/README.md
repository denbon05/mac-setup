# Neovim

My personal Neovim config, built up in small steps while I learn. It uses Neovim's built-in plugin manager, `vim.pack`, and a short list of plugins.

Tested on Neovim 0.13.0 on macOS.

## Install

`make setup` in the repo's root installs Neovim and the tools in `Brewfile` (search tools, language servers, the tree-sitter CLI and delta, which shows diffs) and links this folder to `~/.config/nvim`.

On the first start, Neovim asks before downloading the plugins: press `y`. The syntax parsers are then built in the background, so restart Neovim once more to see the colors. The versions are pinned in `nvim-pack-lock.json`.

The icons (in markdown headings, checkboxes and code blocks) come from Symbols Nerd Font, which the Brewfile installs. Ghostty and Rex have them built in. iTerm2 shows empty boxes until told to use that font: Settings → Profiles → Text, tick "Use a different font for non-ASCII text" and pick "Symbols Nerd Font Mono".

The colors follow macOS light and dark only if the terminal does:

- iTerm2: Settings → Profiles → Colors, tick "Use separate colors for light and dark mode".
- Ghostty: `theme = light:Catppuccin Latte,dark:Terafox` in its config.
- Rex: Settings → Themes, pick one for Light Mode and one for Dark Mode.

For a Python project that uses uv, start Neovim with `uv run nvim .` so basedpyright can find the packages in `.venv`.

delta shows the diffs of `git diff` and of `Space` `g`. Its settings live in `~/.gitconfig`, which is not in this repo, so add them there on a new machine:

```ini
[core]
	pager = delta
[interactive]
	diffFilter = delta --color-only
[delta]
	navigate = true
	line-numbers = true
	# Show only the new file's line numbers: one column instead of two.
	# A deleted line gets no number, it is not in the new file.
	line-numbers-left-format = ""
	pager = less -iR
[delta "wide"]
	side-by-side = true
```

## Update

`sync-mac` opens Neovim when a plugin is new or at another version than `nvim-pack-lock.json` says. Press `y` if it asks to download a new one, then `:w` to apply the listed versions. If nvim-treesitter is in the list, keep Neovim open until the parsers are built: closing it stops the build halfway. A Neovim that was already open needs `:restart`.

## Layout

```
nvim/                      Linked to ~/.config/nvim
├── init.lua               Entry point: sets the leader key, loads the modules
├── CHEATSHEET.md          Every shortcut I use
├── nvim-pack-lock.json    Plugin versions, written by vim.pack
├── check-plugins.lua      Compares the installed plugins with that list, for make sync
├── syntax/
│   └── cedar.lua          Colors for Cedar and Dogwood policies and Cedar schemas
└── lua/config/
    ├── options.lua        Editor settings
    ├── keymaps.lua        Shortcuts
    ├── center.lua         Shows the line a little above the middle after a jump
    ├── plugins.lua        fzf-lua: find files and search text
    ├── lsp.lua            Language servers: errors, go to definition, completion
    ├── tab.lua            Tab and Enter in the completion menu, as in an IDE
    ├── format.lua         :Format tidies the file with the project's own tools
    ├── colors.lua         Color scheme: catppuccin-latte by day, terafox at night, plus others to try
    ├── treesitter.lua     Detailed syntax highlighting with tree-sitter
    ├── diff.lua           Git changes inside the file, jumps between them
    ├── jumps.lua          [m and ]m land on function and class names
    ├── links.lua          gf opens markdown links at their heading
    ├── markdown.lua       Markdown drawn readable in the file, and previewed in the browser
    ├── cedar.lua          .dw and .cedarschema files open as Cedar
    ├── ai.lua             Jumps to and edits the nearest brackets or quotes
    ├── surround.lua       Adds, deletes and replaces the quotes or brackets around text
    └── splitjoin.lua      gS splits the items inside brackets onto lines and joins them back
```

## Shortcuts

The leader key is Space. Every shortcut, my own and the built-in ones I use, is in [CHEATSHEET.md](CHEATSHEET.md). Inside Neovim, `Space` `?` opens it.

## Plan

Each stage is added only when I feel the need for it.

- [x] Stage 1: settings and shortcuts, no plugins
- [x] Stage 2: file and text search with fzf-lua
- [x] Stage 3: code intelligence with language servers
- [x] Stage 4: color scheme and tree-sitter highlighting
