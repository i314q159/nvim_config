-- Open the current file/project in VSCode
return {
	"xlboy/vscode-opener.nvim",
	keys = {
		{ "<leader>c", "<cmd>lua require('vscode-opener').open()<cr>", desc = "Open VSCode Opener Menu" },
	},
}