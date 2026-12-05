return {
	-- 快速注释/取消注释，<C-\> 切换行注释
	{
		"numToStr/Comment.nvim",
		opts = {
			toggler = { line = "<C-\\>" },
		},
	},
	-- 在 true/false、and/or 等词之间一键切换
	{
		"nguyenvukhang/nvim-toggler",
		keys = {
			{ "<leader>i", "require('nvim-toggler').toggle", desc = "Toggle Word" },
		},
		opts = {},
	},
	-- 重新打开文件时跳回上次编辑的位置
	{
		"ethanholz/nvim-lastplace",
		opts = {},
	},
	-- 离开插入模式/文本变化时自动保存
	{
		"okuuva/auto-save.nvim",
		version = "^1.0.0",
		event = { "InsertLeave", "TextChanged" },
	},
	-- 保存时删除行尾空格和多余空行
	{
		"cappyzawa/trim.nvim",
		opts = {},
	},
	-- 光标处显示绝对行号，让相对行号更直观
	{
		"nacro90/numb.nvim",
		opts = {},
	},
	-- Python 字符串中输入 {} 自动转成 f-string，JS 中输入 ${} 转成模板字符串
	{
		"chrisgrieser/nvim-puppeteer",
	},
	-- 在 f-string 与普通字符串之间切换（快捷键 fs）
	{
		"roobert/f-string-toggle.nvim",
		opts = {
			key_binding = "fs",
		},
	},
	-- 用 shebang 把当前缓冲区一键保存为可执行脚本
	{
		"elentok/scriptify.nvim",
		keys = {
			{ "<leader>s", "<cmd>Scriptify<cr>", desc = "Scriptify" },
		},
		opts = {},
		cmd = { "Scriptify" },
	},
	-- 增强 yank/put：记录复制历史，可翻页选择
	{
		"gbprod/yanky.nvim",
		opts = {},
	},
	-- 智能粘贴：粘贴内容自动匹配当前缩进
	{
		"nemanjamalesija/smart-paste.nvim",
		config = true,
	},
	-- 可视模式下显示空格和 Tab 等空白字符
	{
		"mcauley-penney/visual-whitespace.nvim",
		opts = {},
	},
	-- 自动补全括号、引号
	{
		"windwp/nvim-autopairs",
		opts = {},
	},
	-- 文本排序操作符
	{
		"sQVe/sort.nvim",
		opts = {},
	},
}
