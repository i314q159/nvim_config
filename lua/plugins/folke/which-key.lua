-- Key hints: show available keybindings in a popup after <leader> etc.
return {
	"folke/which-key.nvim",
	event = "VeryLazy",
	opts = {
		preset = "modern",
		triggers = {
			"<leader>",
		},
	},
	keys = {
		{ "<leader>k", "<cmd>WhichKey<cr>", desc = "WhichKey" },
	},
}