return {
	{
		"numToStr/Comment.nvim",
		opts = {
			toggler = { line = "<C-\\>" },
		},
	},
	{
		"nguyenvukhang/nvim-toggler",
		keys = {
			{ "<leader>i", "require('nvim-toggler').toggle", desc = "Toggle Word" },
		},
		opts = {},
	},
	{
		"ethanholz/nvim-lastplace",
		opts = {},
	},
	{
		"okuuva/auto-save.nvim",
		version = "^1.0.0",
		event = { "InsertLeave", "TextChanged" },
	},
	{
		"cappyzawa/trim.nvim",
		opts = {},
	},
	{
		"nacro90/numb.nvim",
		opts = {},
	},
	{
		"chrisgrieser/nvim-puppeteer",
	},
	{
		"roobert/f-string-toggle.nvim",
		opts = {
			key_binding = "fs",
		},
	},
	{
		"elentok/scriptify.nvim",
		keys = {
			{ "<leader>s", "<cmd>Scriptify<cr>", desc = "Scriptify" },
		},
		opts = {},
		cmd = { "Scriptify" },
	},
	{
		"gbprod/yanky.nvim",
		opts = {},
	},
	{
		"nemanjamalesija/smart-paste.nvim",
		config = true,
	},
	{
		"mcauley-penney/visual-whitespace.nvim",
		opts = {},
	},
	{
		"windwp/nvim-autopairs",
		opts = {},
	},
	{
		"sQVe/sort.nvim",
		opts = {},
	},
}
