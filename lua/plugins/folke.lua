return {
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
	{
		"folke/todo-comments.nvim",
		opts = {},
	},
	{
		"folke/trouble.nvim",
		opts = {
			position = "bottom",
			icons = true,
			auto_close = true,
		},
	},
	{
		"folke/lazydev.nvim",
		opts = {},
	},
}
