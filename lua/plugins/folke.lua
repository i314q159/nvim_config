return {
	-- 按键提示：输入 <leader> 等前缀时弹窗显示可用键位
	{
		"folke/which-key.nvim",
		event = "VeryLazy",
		opts = {
			preset = "modern",
			triggers = {
				"<leader>",
			},
		},
		keys = {
			{ "<leader>k", "<cmd>WhichKey<cr>", desc = "WhichKey" },
		},
	},
	-- 高亮 TODO / FIXME / NOTE 等注释，并支持搜索
	{
		"folke/todo-comments.nvim",
		opts = {},
	},
	-- 底部列表窗口：诊断、引用、符号等
	{
		"folke/trouble.nvim",
		opts = {
			position = "bottom",
			icons = true,
			auto_close = true,
		},
	},
	-- 为 Neovim 配置的 Lua 代码提供 lua_ls 补全与类型提示
	{
		"folke/lazydev.nvim",
		opts = {},
	},
}
