local mirror = require("config.mirror")

-- 需要安装的 LSP 与工具
local lsp_server = {
	"lua_ls",
	"stylua",
	"gopls",
	"shfmt",
	"jq",
}

return {
	-- 把 mason 安装的 LSP 自动注册到 nvim-lspconfig
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"neovim/nvim-lspconfig",
		},
		opts = {},
	},
	-- LSP / linter / formatter 的安装管理器
	{
		"mason-org/mason.nvim",
		opts = {
			max_concurrent_installers = require("math").huge,
			github = {
				download_url_template = mirror .. "https://github.com/%s/releases/download/%s/%s",
			},
			ui = {
				icons = {
					package_installed = "++",
					package_pending = "->",
					package_uninstalled = "--",
				},
			},
		},
	},
	-- 启动时自动安装 ensure_installed 中列出的工具
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		opts = {
			ensure_installed = lsp_server,
		},
	},
	-- 右下角显示 LSP 加载进度
	{
		"j-hui/fidget.nvim",
		opts = {},
	},
}
