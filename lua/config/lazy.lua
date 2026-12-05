-- Shared GitHub mirror
local mirror = require("config.mirror")

-- Bootstrap lazy.nvim: clone it into stdpath("data")/lazy/lazy.nvim on first launch
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"

if not vim.uv.fs_stat(lazypath) then
	-- --filter=blob:none: fetch only the files we need, faster clone
	vim.fn.system({
		"git",
		"clone",
		"--filter=blob:none",
		mirror .. "https://github.com/folke/lazy.nvim.git",
		"--branch=stable",
		lazypath,
	})
end
-- Add lazy.nvim to runtimepath so require("lazy") works
vim.opt.rtp:prepend(lazypath)

-- lazy.nvim configuration
local opts = {
	-- Download/update plugins through the mirror
	git = {
		url_format = mirror .. "https://github.com/%s.git",
	},
	-- Check for plugin updates in the background, no notifications
	checker = {
		enabled = true,
		notify = false,
	},
	-- Disable luarocks support
	rocks = {
		enabled = false,
	},
}

-- lua/plugins/<folder>/<plugin>.lua: authors with several plugins keep their own
-- folder; single-plugin authors go to lua/plugins/others/. lazy.nvim's import
-- does not recurse into subdirectories, so collect each folder and import it
-- explicitly. New folders are picked up automatically.
local specs = {}
local plugin_root = vim.fn.stdpath("config") .. "/lua/plugins"
for _, dir in ipairs(vim.fn.glob(plugin_root .. "/*", false, true)) do
	if vim.fn.isdirectory(dir) == 1 then
		specs[#specs + 1] = { import = "plugins." .. vim.fn.fnamemodify(dir, ":t") }
	end
end

require("lazy").setup(specs, opts)

-- <leader>l opens the lazy.nvim UI, <leader>m opens the mason UI
vim.api.nvim_set_keymap("n", "<leader>l", "<cmd>Lazy<cr>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>m", "<cmd>Mason<cr>", { noremap = true, silent = true })
