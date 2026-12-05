return {
	-- Key hints: show available keybindings in a popup after <leader> etc.
	{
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
	},
	-- Highlight TODO / FIXME / NOTE comments and search them
	{
		"folke/todo-comments.nvim",
		opts = {},
	},
	-- Bottom list window for diagnostics, references, symbols, etc.
	{
		"folke/trouble.nvim",
		opts = {
			position = "bottom",
			icons = true,
			auto_close = true,
		},
	},
	-- lua_ls completion and type hints for Neovim config
	{
		"folke/lazydev.nvim",
		opts = {},
	},
}
