-- 各文件类型对应的格式化工具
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
	-- 调用外部格式化工具格式化代码
	{
		"sbdchd/neoformat",
	},
	-- 保存时自动格式化，按文件类型选择工具（LSP 作为兜底）
	{
		"stevearc/conform.nvim",
		opts = {
			formatters_by_ft = fmt_settings,
			format_on_save = {
				lsp_format = "fallback",
			},
		},
	},
	-- 光标在行首按 <Tab> 时像 VSCode 一样自动缩进
	{
		"vidocqh/auto-indent.nvim",
		opts = {},
	},
	-- 缩进参考线
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		opts = {},
	},
}
