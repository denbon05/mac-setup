# Cheatsheet

Keys are tapped one after another, except `Ctrl`, `Shift` and `Option`, which are held. Caps Lock is `Ctrl` when held and `Esc` when tapped, and Esc turns Caps Lock on and off (Karabiner, see the README at the repo's root). Everything is for Normal mode unless it says otherwise. `Space` `?` opens this file, `Space` `?` again or `q` closes it.

Keys marked with ★ are not in plain Neovim: this config or one of its plugins adds them. Keys inside a window that a ★ key opens, such as a search window, carry no ★: none of them is in plain Neovim either. The rest are built into Neovim; some work a little differently here, such as "shown high" below.

`;` and `:` are swapped in Normal and Visual mode (★): `;` starts a command, so every `:command` below is typed as `;command`. `:` (Shift-`;`) repeats the last `f` / `t` jump.

"Shown high" below means the line lands a little above the middle of the window, 30% from the top, so a pane opening at the bottom doesn't hide it.

## Open a file

`Space` `f`, `Space` `Shift-f` and `Space` `Shift-b` open a search window; its keys are in "Inside a search window" below.

```
Space f ★        Find a file by part of its name. Full screen, the list on the
                 left and the file on the right, like Space g
Space Shift-f ★  The same, including the files git ignores (.env, docs/steps)
Space Shift-b ★  Pick one of the open files
gf               Open the file whose path is under the cursor. On a markdown
                 link with #heading it lands on that heading. Ctrl-o goes back
gx               Open the path or link under the cursor in its macOS app or
                 the browser
:e path + Tab    Open a file by its path
```

Reload or delete the current file:

```
:e         Read the current file from disk again
:e!        The same, and throw away my unsaved changes
:Delete ★  Move the current file to the Trash and close it. It asks first.
           Finder's Put Back restores it
```

## File tree

```
Space e ★        Show or hide the file list on the left
Space Shift-e ★  Open the file list at the current file's folder, with the
                 cursor on that file
```

Inside the file list:

```
Enter  Open the file / go into the folder
-      Go up one folder
p      Preview the file in a window above, the cursor stays in the list.
       Ctrl-w z closes the preview from anywhere
x      Open the file in its macOS app (Preview, Excel, Pages). For PDF, Word,
       Excel: Neovim can't show them
qf     Show the file's size (5.1M) and date at the bottom
%      Make a new file in the folder the list shows: it asks the name and
       opens the file. It appears on disk when I save it. To make it in a
       subfolder, go into that folder first
d      Make a new folder (directory), in the folder the list shows too
R      Rename the file or folder under the cursor. Change the folder in the
       path to move it
mf mt  Mark a file with mf, then the folder to put it in with mt. Then mc
       copies it there, mm moves it
mu     Unmark all marked files
D      Move to the Trash. It asks first: press y. Takes the files marked with
       mf, or the lines selected with V, or the cursor line. A folder goes
       with all inside. Finder's Put Back restores them. Not in the
       tree view (i). The Delete key (fn-Backspace) does the same
Space y p ★  Copy the full path of the file or folder under the cursor. Not in
       the tree view (i)
gh     Show or hide the files that start with a dot (.env, .github)
s / r  Sort by name, time or size / reverse the order
i      Switch the view: list, details, columns, tree
I      Show or hide the help at the top, with the folder's path. It is hidden
       at first
F5 ★   Refresh the list: files made outside Neovim show up only then. Space e
       twice does it too, but goes back to the project folder
```

## Search the project

```
Space / ★       Search for text in every file of the project. What I type is
                a regex, a pattern: . ( [ * and the like have a special
                meaning. Full screen, long lines wrap
:FzfLua grep ★  The same for text exactly as typed, no regex: paste it at
                "Grep For>", Enter. Typing then filters the lines found,
                Ctrl-g switches back to the regex search
```

Inside `Space` `/`:

```
Ctrl-s    Turn keep mode on or off. While on ("Grep (kept)>" in the prompt),
          Space / opens with my last search
Ctrl-r    Turn review mode on or off. While on ("to review" in the prompt),
          only the files with unstaged changes and new files are searched,
          like Ctrl-r in the Space g list
Ctrl-u    Clear the text
Option-h  Add the files that start with a dot (.env), or take them out again
Option-i  Add the files git ignores (.venv too, so slow), or take them
          out again
```

## Inside a search window

These keys work in every list that `Space` `f`, `Space` `Shift-f`, `Space` `Shift-b`, `Space` `/`, `Space` `g` and `Space` `b` open. Typing narrows the list; the preview next to it shows the selected item.

```
Ctrl-j / Ctrl-k  Move the selection down / up. The arrows do it too. Past the
                 last line it continues from the first, and back
Enter            Open the selected item
Esc              Close the search window
```

The preview:

```
Shift-Down / Shift-Up                Scroll the preview by half a page
Option-Shift-Down / Option-Shift-Up  Scroll the preview by a line
F4                                   Show or hide the preview
Option-drag / Shift-drag             Select its text for Cmd-c (iTerm2 / Ghostty, Rex)
```

In `Space` `f`, `Space` `/` and `Space` `Shift-b` the preview is a Neovim window: a click or a plain drag moves the cursor into it. There `y` copies the selection and `Esc` doesn't close the search: `:q` closes the preview, then `Esc` closes the list.

What I type is fzf's search (fzf is the program behind these lists), in every search window except `Space` `/`, where it is a regex:

```
.json$         Only the lines that end with .json
!.json$        Hide the lines that end with .json
!scenarios/    Hide the lines with scenarios/ (a folder)
'router        Exactly "router", not r…o…u…t…e…r spread over the line
!.json$ !.md$  A space means "and": hide both
.py$ | .md$    | means "or": keep both
```

More searches:

```
:FzfLua ★          List every kind of search, to pick one
:FzfLua keymaps ★  Search all shortcuts
```

## Windows

```
Space v ★          Split the window side by side
:split             Split the window top and bottom
Ctrl-h / Ctrl-l ★  Go to the window on the left / on the right
Ctrl-j / Ctrl-k ★  Go to the window below / above
Ctrl-w q           Close the current window. Release Ctrl before q
Ctrl-w o           Keep only the current window
```

## Move around the file

The lines pinned at the top of the window are the class and function the cursor is in, shown when their first line has scrolled away. The bottom right corner shows the cursor's line and column, then where the window is in the file: `Top`, `Bot`, `All` (the whole file fits) or a percentage.

```
Ctrl-d / Ctrl-u      Scroll half a screen down / up
Space j / Space k ★  The same, without Ctrl. In Visual mode too, so the
                     selection grows as the screen scrolls
Ctrl-f / Ctrl-b      Scroll a whole screen down / up
Ctrl-e / Ctrl-y      Scroll the text one line down / up. The cursor stays on
                     its line. 5 Ctrl-e scrolls five lines
gg / G               Jump to the start / end of the file
5j / 5k              Jump five lines down / up. The left margin shows the
                     number to type for each line
} / {                Jump to the next / previous empty line
f + character        Jump to that character on this line
```

## Search in the file

```
/text + Enter  Jump to text in the current file, shown high
?text + Enter  The same, searching upwards
n / N          Jump to the next / previous match, shown high
*              Search for the word under the cursor, shown high
Esc ★          Clear the search highlights
```

## Go to definitions and uses

```
gd ★                Jump to the definition of the name, shown high
Ctrl-o / Ctrl-i     Jump back / forward through the places I jumped from,
                    shown high. A new jump after some Ctrl-o forgets the
                    places ahead, like a browser's Back. Tab does what
                    Ctrl-i does
[m / ]m             Jump up to the name of the function or class the cursor is
                    in / down to the next one (Python, JS, TS). In JSON and
                    JSONL: to the key above / the next key
K                   Show the description of the name. Moving the cursor
                    closes it
K K                 Go into the description window to copy from it.
                    q closes it
grr                 List every place the name is used, without the definition.
                    Only one place: jump there, shown high
```

The list `grr` opens at the bottom:

```
Ctrl-j, then Enter  Go down into the list and jump to the selected place
o ★                 In the list: jump to the selected place and close the
                    list, shown high
q ★                 In the list: close it
]q / [q             Jump to the next / previous place of the list without
                    entering it
:cclose             Close the list. :copen shows it again
```

## Fold code

A fold hides a function, class, `if` block or a dict or list that spans several lines, and leaves its first line. `z` looks like a folded sheet of paper. Files open with everything unfolded (★).

```
za       Fold or unfold the block the cursor is in
zc / zo  Fold (close) / unfold (open) it
zM / zR  Fold everything in the file / unfold everything. M: "more" folding,
         R: "reduce" folding
zj / zk  Jump to the start of the next fold / the end of the previous one
```

## Read markdown

Markdown files are drawn readable: headings, bullets, checkboxes, tables and code blocks with the icon of their language, without the `**` and backticks. Math between `$` signs shows as Unicode, `$x^2$` as x². The line with the cursor, and the whole file in Insert mode, stays raw for editing.

```
Space m ★  Switch between the drawn and the raw markdown in the current file.
           Other files, such as this cheatsheet, stay as they are
Space p ★  Open the file in the browser, drawn like on GitHub, with images and
           mermaid diagrams. The page follows my edits and the cursor.
           Space p again closes it
```

## Edit

```
i / A / o       Type before the cursor / at the end of the line / on a
                new line
Esc             Go back to Normal mode
ciw             Replace the word ("change inner word")
dd / dap        Delete the line / the paragraph
dt + character  Delete up to that character
d/text + Enter  Delete up to that text, over several lines too. The text
                itself stays. c/text does the same and starts typing
.               Repeat the last change
u / Ctrl-r      Undo / redo
grn             Rename the name everywhere
gcc             Comment the line out, or back in
Space d ★       Add or remove a breakpoint() line (debugger; in JS and TS)
```

## Brackets and quotes

`b` stands for any bracket ( [ {, `q` for any quote.

Jump to them:

```
%              Jump from a bracket ( [ { to its pair and back. Not on a
               bracket: to the next one on the line. d% deletes up to the
               pair, v% selects it
[( / ])        Jump back to the ( the cursor is inside / forward to its ).
               [{ / ]} do the same for { }. In f(a, [1, 2]) with the cursor
               on 2, [( lands on the ( after f. No such jump for [ ]:
               use % or f[
g[b / g]b ★    Jump to the opening / closing bracket around the cursor, of any
               kind: the [ of a list, the { of a dict
g[q / g]q ★    The same for quotes
2g[b ★         The same, one bracket further out; 3g[b two
g[b, then _ ★  Jump from inside a list or dict to the name it is assigned to:
               _ goes to the line's first word
```

Change the text inside them:

```
ci"            Replace the text inside quotes
cib / ciq ★    Replace the text inside the nearest bracket ( [ { / the nearest
               quotes. The cursor may stand before them on the line. d instead
               of c deletes, y copies, v selects
cin( / cil( ★  The same for the next / the last ( ) on the line
```

Add, delete or replace them (s for "surround"):

```
saiw" ★        Put quotes around the word ("surround add inner word").
               ) instead of " gives (word), ( gives ( word )
v, then sa" ★  Put quotes around the selection
sd" ★          Delete the quotes, or ) ] }, around the cursor
sr)] ★         Replace the ( ) around the cursor with [ ]
sr[] / sr][ ★  Remove / add the spaces inside [ ]: [ 1 ] becomes [1] and back.
               The same with () and )(, {} and }{
```

## Tidy code

```
:Format ★  Tidy the whole file with the project's own tools and settings: Ruff
           in Python (fixes too, such as unused imports), ESLint and then
           Prettier in JS and TS. Saves first; u undoes it
gqq        Tidy the line as Ruff formats Python: a space after each comma,
           none inside brackets. V, select, gq for the selected lines;
           gg, gq, G for the whole file
gS ★       Inside ( ) [ ] or { }: put each item between the commas on a line
           of its own. gS again joins them back
J          Join the next line onto this one, with a space between
r + Enter  Break the line at the cursor: the character under it (the space
           after a comma) becomes a line break
```

## Complete while typing

In Insert mode. After a dot the menu opens by itself.

```
Tab ★            Open the menu, right after a letter or a dot. With the menu
                 open: pick the next item. In code with gaps to fill, such as
                 a function's arguments after accepting it: go to the next
                 gap. Anywhere else: a normal Tab
Shift-Tab ★      Pick the previous item, or go to the previous gap
Enter ★          Accept the item. With nothing picked: a new line
Ctrl-Space ★     Open the menu anywhere, also on an empty line: everything
                 that can be typed there. Typing narrows the list
Ctrl-e           Close the menu without picking anything
Ctrl-n / Ctrl-p  Pick the next / previous item too
Ctrl-y           Accept the item too
```

## Replace text

```
:%s/old/new/g         Replace every match in the file (% = all lines,
                      g = every match on a line, not just the first)
:%s/old/new/gc        The same, asking each time: y yes, n skip, a all the
                      rest, q stop
:%s/old/new/gi        The same, ignoring upper and lower case
V, move, then :       Select lines first: Neovim types :'<,'> for me, then
                      s/old/new/g replaces only in those lines
:'<,'>s/\%Vold/new/g  Replace only inside the exact characters selected with v
:%s//new/g            Empty pattern = my last / search. Search first, check
                      what is highlighted, then replace
:%s/\v(\w+)_(\w+)/\2_\1/g
                      \v = normal regex, ( + | { need no backslash.
                      \1 \2 = the groups in ( ), & = the whole match
```

The changes show in the file while I type the command; `Esc` cancels.

## Select, copy and paste

```
V / v        Select lines / characters (Visual mode)
y            Copy the selection
p            Paste
Space y p ★  Copy the full path of the current file, or in the file list
             (Space e) of the file under the cursor
```

Everything copied with `y` or deleted with `dd` and `x` lands in the macOS clipboard.

## Spelling

English and Russian. Off until I turn it on; in code only comments and strings are checked.

```
Space z ★  Turn spell checking on or off in this window. Misspelled words get
           underlined
]s / [s    Jump to the next / previous misspelled word
z=         List the fixes for the word: type a number, then Enter
zg / zw    Mark the word as correct / wrong in my own word list
zug        Undo zg or zw on the word
```

## Errors and warnings

The checker reads my code as I type: basedpyright and Ruff for Python, tsc for JS and TS. A problem gets an E or W mark in the left column, an underline and a message at the end of the line.

```
]d / [d       Jump to the next / previous problem in the file
Ctrl-w d      Show the full text of the problem. Ctrl-w d again goes into it:
              j yy copies the message for Cmd-v, q closes
gra           Offer fixes for the problem
Space x ★     Show or hide the messages at the end of the lines.
              The E / W marks and the underlines stay
:lsp restart  Restart the checker when its problems are out of date, such as
              after a file changed outside Neovim
```

## Debug

Put `breakpoint()` on a line with `Space` `d` and run the program in a terminal. It stops there with a `(Pdb)` prompt:

```
n       Run the next line
s       Step into the function
c       Continue to the next breakpoint
p name  Print a variable
l       Show the code around
q       Quit
```

## Review changes

The line numbers of added, changed and deleted lines are colored. A staged change counts as reviewed and is no longer marked.

```
Space g ★          List the files changed since the last commit, with the diff
                   on the right. Opens the view I used last
                   (Ctrl-r / Ctrl-s / Ctrl-a)
Ctrl-n / Ctrl-p ★  Jump to the next / previous change in the file and scroll
                   so the whole change is visible. The bottom line says which
                   one it is: Change 2/5
Space o ★          Show or hide the changes inside every open file: deleted
                   lines appear above, added lines get a background
gh gh ★            Stage the change under the cursor
Space s ★          Stage the whole current file. Saves it first
:Restore ★         Throw away the unstaged and unsaved changes of the current
                   file. The staged ones stay. It asks first
Space b ★          Show who changed each line of the file and when ("blame").
                   Full screen, the commit below the list.
                   Enter jumps to the line
:FzfLua git_diff ★  The files changed since the last commit, with the diff on
                    the right, full screen. New files git doesn't track yet
                    are left out. ref=main compares with the branch main
```

Inside the `Space` `g` list. It is a search window, so `Shift-Down` scrolls the diff and `Enter` opens the file.

```
Left / Right  Stage / unstage the selected file. Right only moves staged
              changes back to unstaged: it never throws anything away
Ctrl-x        Throw away ALL the file's changes since the last commit, the
              staged ones too (deletes a new file). It asks first
Ctrl-r        Show only the files that still have unstaged changes, and only
              those changes ("to review")
Ctrl-s        Show only the staged files, and only their staged changes
Ctrl-a        Show all the changes again
```

## Git in the terminal

```
git diff                             Show every change. j / k scroll,
                                     n / N jump between files, q quits
git -c delta.side-by-side=true diff  The same, old and new side by side
git diff path                        Show the changes of one file
git add -p                           Stage piece by piece: y takes a piece,
                                     n skips it
git restore path                     Throw away the unstaged changes of a
                                     file. The staged ones stay
git restore -p path                  The same piece by piece: y throws a piece
                                     away, n keeps it
```

## Save and quit

```
Space w ★  Save
:w         The same
:wa        Save every file
:wqa       Save every file and quit
:qa        Quit
:qa!       Quit and throw away unsaved changes
:restart   Restart Neovim, to pick up a config change
```

`:wq` and `:q` close only the current window. With several windows open, quit with `:wqa` or `:qa`.

## When lost

`Esc`, then `u` if something broke. Completely stuck: `Esc`, `:qa!`, `Enter`, and start Neovim again. What was saved stays on disk.
