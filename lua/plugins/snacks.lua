return {
	-- One plugin, many modules: picker, notifier, input, terminal, dashboard, ...
	{
		"folke/snacks.nvim",
		priority = 1000,
		lazy = false,
		opts = {
			picker = { enabled = true },
			notifier = { enabled = true },
			input = { enabled = true },
			terminal = { enabled = true },
		},
		keys = {
			{ "<leader>ff", function() Snacks.picker.files() end, desc = "Find Files" },
			{ "<leader>fg", function() Snacks.picker.grep() end, desc = "Grep Project" },
			{ "<leader>fw", function() Snacks.picker.grep_word() end, mode = { "n", "x" }, desc = "Grep Word" },
			{ "<leader>fb", function() Snacks.picker.buffers() end, desc = "Find Buffers" },
			{ "<leader>fr", function() Snacks.picker.recent() end, desc = "Recent Files" },
			{ "<leader>fh", function() Snacks.picker.help() end, desc = "Help Pages" },
			{ "<leader>fd", function() Snacks.picker.diagnostics() end, desc = "Diagnostics" },
			{ "<leader>fs", function() Snacks.picker.lsp_symbols() end, desc = "LSP Symbols" },
			{ "<leader>tt", function() Snacks.terminal.toggle() end, desc = "Toggle Terminal" },
			{ "<leader>un", function() Snacks.notifier.hide() end, desc = "Dismiss Notifications" },
		},
	},
}
