
-- Syntax highlighting. Tree-sitter is a parser: it reads the code the way a
-- compiler does, so it can tell a function name from a variable, a class or a
-- parameter. Without it Neovim only guesses with simple patterns, which is why
-- so few colors showed up.

-- When vim.pack updates nvim-treesitter, update the parsers too, because each
-- plugin version expects matching parser versions. This has to be set up
-- before vim.pack.add below.
vim.api.nvim_create_autocmd("PackChanged", {
  callback = function(ev)
    if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
      vim.cmd("TSUpdate")
    end
  end,
})

-- nvim-treesitter downloads the parsers and holds the rules that say which
-- piece of code gets which color. It needs: brew install tree-sitter-cli
vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter" })

-- Download and build a parser for each of these languages. This runs in the
-- background on the first start and does nothing once they are installed.
-- "tsx" is TypeScript with JSX, used in React files. "markdown" reads the
-- blocks of a markdown file (headings, lists, code) and "markdown_inline" the
-- text inside them (bold, links, `code`); lua/config/markdown.lua needs both.
-- It also uses "html" for the HTML tags and comments in a markdown file, and
-- "latex" for math between $ signs. "mermaid" colors the code of the
-- diagrams in ```mermaid blocks.
require("nvim-treesitter").install({
  "python",
  "typescript",
  "tsx",
  "javascript",
  "json",
  "yaml",
  "toml",
  "bash",
  "markdown",
  "markdown_inline",
  "html",
  "latex",
  "mermaid",
})

-- A .jsonl file (one JSON object per line) gets the filetype "jsonl", and no
-- parser has that name. The json parser reads it fine, so it serves both.
vim.treesitter.language.register("json", "jsonl")

-- Each time a file is opened, turn tree-sitter highlighting on for it.
-- pcall means "try it, and ignore the error": a file type that has no parser
-- installed simply keeps the old highlighting. pcall returns true when it
-- worked, so the folds below are set only for files tree-sitter can read.
vim.api.nvim_create_autocmd("FileType", {
  callback = function()
    if pcall(vim.treesitter.start) then
      -- Folds: a function, class, if block or multi-line dict or list can
      -- be collapsed to its first line (za and friends, see the cheatsheet).
      -- tree-sitter knows where each of them starts and ends. vim.wo[0][0]
      -- sets the option for this file in this window only, like :setlocal,
      -- so another file opened later in the window keeps its own folds.
      vim.wo[0][0].foldmethod = "expr"
      vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
    end
  end,
})

-- Sticky header: when the start of the function or class around the cursor
-- has scrolled off the screen, keep its first line pinned at the top of the
-- window, like "sticky scroll" in VS Code.
vim.pack.add({ "https://github.com/nvim-treesitter/nvim-treesitter-context" })

require("treesitter-context").setup({
  -- Pin at most 3 lines, for example the class, the function and an "if".
  max_lines = 3,
  -- When more than 3 would be pinned, drop the innermost ones, so the class
  -- and the function names stay.
  trim_scope = "inner",
})
