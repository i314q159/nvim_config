-- Formatters by file type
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
	-- Format code with external formatters
	{
		"sbdchd/neoformat",
	},
	-- Format on save using per-filetype formatters (LSP as fallback)
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = fmt_settings,
			format_on_save = {
				lsp_format = "fallback",
			},
		},
	},
	-- VSCode-like auto indent when pressing <Tab> at column 1
	{
		"vidocqh/auto-indent.nvim",
		opts = {},
	},
	-- Indent guides
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		opts = {},
	},
}
