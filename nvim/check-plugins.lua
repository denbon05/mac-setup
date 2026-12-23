-- Exits with 1 when a plugin is missing or at another version than
-- nvim-pack-lock.json says, and prints which one.
local lock_path = vim.fn.stdpath("config") .. "/nvim-pack-lock.json"
local lock = vim.json.decode(table.concat(vim.fn.readfile(lock_path), "\n"))
-- The folder vim.pack installs plugins into.
local plugins_dir = vim.fn.stdpath("data") .. "/site/pack/core/opt/"
local all_match = true
for name, locked in pairs(lock.plugins) do
  -- For a missing plugin this holds git's error, so it differs as well.
  local installed_rev = vim.trim(vim.fn.system({ "git", "-C", plugins_dir .. name, "rev-parse", "HEAD" }))
  if installed_rev ~= locked.rev then
    print(name .. ": installed " .. installed_rev .. ", lockfile " .. locked.rev)
    all_match = false
  end
end
os.exit(all_match and 0 or 1)
