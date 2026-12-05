-- Quickly switch buffers / marks / tabpages / colorschemes
return {
	"toppair/reach.nvim",
	cmd = { "ReachOpen" },
	opts = {},
	keys = {
		{ "<leader>b", "<cmd>ReachOpen buffers<cr>", desc = "ReachOpen Buffers" },
	},
}