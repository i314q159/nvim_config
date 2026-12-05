-- Winbar breadcrumbs: file path and symbol hierarchy
return {
	"Bekaboo/dropbar.nvim",
	config = function()
		local api = require("dropbar.api")
		vim.keymap.set("n", "<leader>;", api.pick, { desc = "Pick Symbols in Winbar" })
		vim.keymap.set("n", "[;", api.goto_context_start, { desc = "Go to Start of Context" })
		vim.keymap.set("n", "];", api.select_next_context, { desc = "Select Next Context" })
	end,
}