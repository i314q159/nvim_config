return {
	-- 文件浏览器：像编辑缓冲区一样增删改文件
	{
		"stevearc/oil.nvim",
		opts = {},
		-- 文件类型图标
		dependencies = { "nvim-tree/nvim-web-devicons" },
		keys = {
			{ "<leader>e", "<cmd>Oil .<cr>", desc = "Oil root directory" },
		},
	},
}
