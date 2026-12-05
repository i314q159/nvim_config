local mirror = require("config.mirror")

-- Installer/manager for LSP servers, linters and formatters
return {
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
}