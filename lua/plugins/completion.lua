return {
	-- 补全引擎：LSP、路径、snippet，回车确认
	{
		"saghen/blink.cmp",
		version = "1.*",
		opts = {
			keymap = {
				preset = "enter",
			},
			completion = {
				documentation = {
					auto_show = true,
				},
			},
			signature = {
				enabled = true,
			},
			cmdline = {
				completion = {
					menu = {
						auto_show = true,
					},
				},
			},
		},
	},
}
