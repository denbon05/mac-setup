-- Jump to and edit the nearest brackets or quotes. mini.ai changes what
-- "inside" and "around" mean in keys such as ci( and da": the cursor no
-- longer has to stand inside the brackets, the nearest pair on the line
-- counts too. It also adds two jumps, g[ and g], to the edges of a pair.
vim.pack.add({ "https://github.com/nvim-mini/mini.ai" })

-- Load mini.ai with its default settings. The keys, with the letters it adds
-- for "any bracket" (b) and "any quote" (q):
--   ci( cib ciq   Replace the text inside ( ), inside the nearest bracket of
--                 any kind, inside the nearest quotes. The pair around the
--                 cursor counts first, then the next one after it.
--   cin( cil(     The same for the next / the last ( ) on the line, even
--                 when the cursor is inside another pair ("next", "last").
--   g[b g]b       Jump to the opening / closing bracket around the cursor,
--                 such as the [ of a list or the { of a dict.
--   g[q g]q       The same for quotes.
-- It reads characters only, so it works the same in every language.
require("mini.ai").setup({})
