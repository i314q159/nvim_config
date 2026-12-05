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

-- Load all plugins from lua/plugins/ (each file returns a list of specs)
require("lazy").setup({ { import = "plugins" } }, opts)

-- <leader>l opens the lazy.nvim UI, <leader>m opens the mason UI
vim.api.nvim_set_keymap("n", "<leader>l", "<cmd>Lazy<cr>", { noremap = true, silent = true })
vim.api.nvim_set_keymap("n", "<leader>m", "<cmd>Mason<cr>", { noremap = true, silent = true })
