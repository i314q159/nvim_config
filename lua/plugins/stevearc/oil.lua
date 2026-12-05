-- File explorer: edit the filesystem like a buffer
return {
	"stevearc/oil.nvim",
	opts = {},
	-- File type icons
	dependencies = { "nvim-tree/nvim-web-devicons" },
	keys = {
		{ "<leader>e", "<cmd>Oil .<cr>", desc = "Oil root directory" },
	},
}