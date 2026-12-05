-- Auto-save after InsertLeave/text changes (1s debounce by default)
return {
	"okuuva/auto-save.nvim",
	version = "^1.0.0",
	event = "VeryLazy",
	-- opts is required, otherwise lazy.nvim never calls setup() and auto-save stays off
	opts = {
		condition = function(buf)
			-- Only save normal file buffers; skip special ones like oil / terminal / help
			return vim.bo[buf].buftype == ""
		end,
	},
}