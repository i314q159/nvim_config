local fmt_settings = {
	lua = {
		"stylua",
	},
	sh = {
		"shfmt",
	},
	json = {
		"jq",
	},
}

return {
	{
		"sbdchd/neoformat",
	},
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = fmt_settings,
			format_on_save = {
				lsp_format = "fallback",
			},
		},
	},
	{
		"vidocqh/auto-indent.nvim",
		opts = {},
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		opts = {},
	},
}
