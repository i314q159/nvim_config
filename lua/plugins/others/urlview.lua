-- Extract URLs from text and open them with a picker
return {
	"axieax/urlview.nvim",
	keys = {
		{ "<leader>u", "<cmd>UrlView buffer<cr>", desc = "Urlview Buffer" },
	},
	opts = {},
}