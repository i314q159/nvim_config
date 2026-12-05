local mirror = require("config.mirror")

-- LSP servers and tools to install
local lsp_server = {
	"lua_ls",
	"stylua",
	"gopls",
	"shfmt",
	"jq",
}

return {
	-- Registers mason-installed LSP servers with nvim-lspconfig
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = {
			"neovim/nvim-lspconfig",
		},
		opts = {},
	},
	-- Installer/manager for LSP servers, linters and formatters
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
	-- Installs the tools listed in ensure_installed on startup
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		opts = {
			ensure_installed = lsp_server,
		},
	},
	-- Shows LSP loading progress in the bottom-right corner
	{
		"j-hui/fidget.nvim",
		opts = {},
	},
}
