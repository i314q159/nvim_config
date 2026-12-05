-- Save the current buffer as an executable script with a shebang
return {
	"elentok/scriptify.nvim",
	keys = {
		{ "<leader>s", "<cmd>Scriptify<cr>", desc = "Scriptify" },
	},
	opts = {},
	cmd = { "Scriptify" },
}