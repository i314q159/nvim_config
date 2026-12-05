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

-- Format on save using per-filetype formatters (LSP as fallback)
return {
	"stevearc/conform.nvim",
	opts = {
		formatters_by_ft = fmt_settings,
		format_on_save = {
			lsp_format = "fallback",
		},
	},
}