-- Installs the tools listed in ensure_installed on startup
return {
	"WhoIsSethDaniel/mason-tool-installer.nvim",
	opts = {
		ensure_installed = {
			"lua_ls",
			"stylua",
			"gopls",
			"shfmt",
			"jq",
		},
	},
}