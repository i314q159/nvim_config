-- Treesitter-aware comment strings for Neovim's native gc / gcc
return {
	"folke/ts-comments.nvim",
	event = "VeryLazy",
	opts = {},
	keys = {
		{ "<C-\\>", "gcc", desc = "Toggle Line Comment" },
	},
}