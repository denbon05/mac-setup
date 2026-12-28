-- Editor settings. "vim.o" is how Lua reaches Neovim's options.
-- We store it in a short name, "o", to save typing below.
local o = vim.o

-- Show line numbers in the left margin.
o.number = true

-- Show every other line's DISTANCE from the cursor instead of its real number.
-- If a line you want shows 5, then typing 5j jumps straight down to it.
-- (j means "down", k means "up", and a number in front repeats the command.)
o.relativenumber = true

-- Always keep a narrow column on the far left for error markers.
-- Without this, the text shifts sideways when a marker appears.
o.signcolumn = "yes"

-- Highlight the line the cursor is on, so it's easy to find.
o.cursorline = true

-- Keep at least 8 lines visible above and below the cursor when scrolling.
o.scrolloff = 8

-- A line wider than the window continues on the next row (Neovim does that by
-- default). Break it at a space or a punctuation mark, never inside a word.
-- Only the screen changes: the file keeps one long line.
o.linebreak = true

-- The continued part starts at the line's indent, not at the left edge, so a
-- wrapped line inside a function still looks like part of it.
o.breakindent = true

-- Open every file with all its folds open: nothing is collapsed until I
-- press za or zM. 99 means "folds up to 99 levels deep are open".
o.foldlevelstart = 99

-- A collapsed fold shows its first line with its usual colors, for example
-- "def check_version(...):", instead of "+-- 12 lines: def check...".
o.foldtext = ""

-- Make search ignore upper and lower case...
o.ignorecase = true

-- ...unless your search contains a capital letter. Then case matters.
o.smartcase = true

-- Pressing Tab inserts spaces rather than a tab character.
o.expandtab = true

-- One level of indentation is 2 spaces. Python files automatically use 4.
o.shiftwidth = 2

-- A tab character already in a file is displayed 2 columns wide.
o.tabstop = 2

-- A new side-by-side split opens on the right.
o.splitright = true

-- A new top-and-bottom split opens below.
o.splitbelow = true

-- Remember undo history after you close a file.
o.undofile = true

-- Share copy and paste with macOS. Note that deleting text also copies it.
o.clipboard = "unnamedplus"

-- In the file list (Space e), show file sizes as 5.1M instead of 5300000
-- bytes, in qf and in the details view. "H" counts in steps of 1024; "h"
-- would count in 1000s, but macOS ls doesn't take the option it needs.
vim.g.netrw_sizestyle = "H"

-- Hide the help at the top of the file list (Space e). I in the list shows it
-- and hides it again.
vim.g.netrw_banner = 0

-- The languages spell checking uses, once Space z turns it on. English comes
-- with Neovim; the first time, Neovim offers to download Russian: press y.
o.spelllang = "en,ru"

-- Ctrl-o and Ctrl-i walk the list of places I jumped from. By default a jump
-- made after some Ctrl-o goes to the end of that list, so the places I went
-- back over stay in it, and Ctrl-o later walks that old path again. "stack"
-- drops them instead, like a browser's Back button after clicking a new link.
-- "clean", the default, drops the places in files that are no longer open.
o.jumpoptions = "stack,clean"
