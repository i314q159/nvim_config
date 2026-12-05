require("config.options")
require("config.keymaps")
require("config.lazy")

-- v0.12
require("vim._core.ui2").enable({
	enabled = true,
})

vim.opt.packpath:append(vim.fn.stdpath("config") .. "/site")
vim.cmd("packloadall")

vim.pack.add({
	{ src = require("config.mirror") .. "https://github.com/catppuccin/nvim", name = "catppuccin" },
})
vim.cmd.colorscheme("carbonfox")
