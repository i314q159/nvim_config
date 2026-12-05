return {
	-- 高亮光标下的单词
	{
		"sontungexpt/stcursorword",
		opts = {},
	},
	-- 轻量 diff：在缓冲区中标记并操作改动块
	{
		"echasnovski/mini.diff",
		opts = {},
	},
	-- 屏幕上实时显示按下的按键（录屏/演示用）
	{
		"nvzone/showkeys",
		cmd = "ShowkeysToggle",
		opts = {
			maxkeys = 5,
		},
	},
	-- 快速切换 buffer / mark / tabpage / colorscheme
	{
		"toppair/reach.nvim",
		cmd = { "ReachOpen" },
		opts = {},
		keys = {
			{ "<leader>b", "<cmd>ReachOpen buffers<cr>", desc = "ReachOpen Buffers" },
		},
	},
	-- 提取文本中的 URL 并用选择器打开
	{
		"axieax/urlview.nvim",
		keys = {
			{ "<leader>u", "<cmd>UrlView buffer<cr>", desc = "Urlview Buffer" },
		},
		opts = {},
	},
	-- 在 VSCode 中打开当前文件/项目
	{
		"xlboy/vscode-opener.nvim",
		keys = {
			{ "<leader>c", "<cmd>lua require('vscode-opener').open()<cr>", desc = "Open VSCode Opener Menu" },
		},
	},
}
