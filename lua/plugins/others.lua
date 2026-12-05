return {
	-- Highlight the word under the cursor
	{
		"sontungexpt/stcursorword",
		opts = {},
	},
	-- Lightweight diff: mark and operate on changed hunks in the buffer
	{
		"echasnovski/mini.diff",
		opts = {},
	},
	-- Show pressed keys on screen (for screencasts/demos)
	{
		"nvzone/showkeys",
		cmd = "ShowkeysToggle",
		opts = {
			maxkeys = 5,
		},
	},
	-- Quickly switch buffers / marks / tabpages / colorschemes
	{
		"toppair/reach.nvim",
		cmd = { "ReachOpen" },
		opts = {},
		keys = {
			{ "<leader>b", "<cmd>ReachOpen buffers<cr>", desc = "ReachOpen Buffers" },
		},
	},
	-- Extract URLs from text and open them with a picker
	{
		"axieax/urlview.nvim",
		keys = {
			{ "<leader>u", "<cmd>UrlView buffer<cr>", desc = "Urlview Buffer" },
		},
		opts = {},
	},
	-- Open the current file/project in VSCode
	{
		"xlboy/vscode-opener.nvim",
		keys = {
			{ "<leader>c", "<cmd>lua require('vscode-opener').open()<cr>", desc = "Open VSCode Opener Menu" },
		},
	},
}
