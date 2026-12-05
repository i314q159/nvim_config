return {
	-- Fast comment/uncomment, <C-\> toggles line comment
	{
		"numToStr/Comment.nvim",
		opts = {
			toggler = { line = "<C-\\>" },
		},
	},
	-- Toggle between true/false, and/or, etc.
	{
		"nguyenvukhang/nvim-toggler",
		keys = {
			{ "<leader>i", "require('nvim-toggler').toggle", desc = "Toggle Word" },
		},
		opts = {},
	},
	-- Jump back to the last edit position when reopening a file
	{
		"ethanholz/nvim-lastplace",
		opts = {},
	},
	-- Auto-save after InsertLeave/text changes (1s debounce by default)
	{
		"okuuva/auto-save.nvim",
		version = "^1.0.0",
		event = "VeryLazy",
		-- opts is required, otherwise lazy.nvim never calls setup() and auto-save stays off
		opts = {
			condition = function(buf)
				-- Only save normal file buffers; skip special ones like oil / terminal / help
				return vim.bo[buf].buftype == ""
			end,
		},
	},
	-- Trim trailing whitespace and empty lines on save
	{
		"cappyzawa/trim.nvim",
		opts = {},
	},
	-- Show the absolute line number at the cursor for better relative numbers
	{
		"nacro90/numb.nvim",
		opts = {},
	},
	-- Typing {} in a Python string turns it into an f-string; ${} in JS becomes a template string
	{
		"chrisgrieser/nvim-puppeteer",
	},
	-- Toggle between f-string and regular strings (key: fs)
	{
		"roobert/f-string-toggle.nvim",
		opts = {
			key_binding = "fs",
		},
	},
	-- Save the current buffer as an executable script with a shebang
	{
		"elentok/scriptify.nvim",
		keys = {
			{ "<leader>s", "<cmd>Scriptify<cr>", desc = "Scriptify" },
		},
		opts = {},
		cmd = { "Scriptify" },
	},
	-- Enhanced yank/put: keep a copy history and cycle through it
	{
		"gbprod/yanky.nvim",
		opts = {},
	},
	-- Smart paste: paste at the correct indentation level
	{
		"nemanjamalesija/smart-paste.nvim",
		config = true,
	},
	-- Show whitespace characters in visual mode
	{
		"mcauley-penney/visual-whitespace.nvim",
		opts = {},
	},
	-- Auto-close brackets and quotes
	{
		"windwp/nvim-autopairs",
		opts = {},
	},
	-- Text sorting operator
	{
		"sQVe/sort.nvim",
		opts = {},
	},
}
