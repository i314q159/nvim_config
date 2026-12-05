return {
	-- Show match index/count next to matches while searching, with quick jump
	{
		"kevinhwang91/nvim-hlslens",
		opts = {},
	},
	-- Jump to any location in a few keystrokes; optional Treesitter selections
	{
		"folke/flash.nvim",
		opts = {},
		keys = {
			{ "s", function() require("flash").jump() end, mode = { "n", "x", "o" }, desc = "Flash Jump" },
			{ "S", function() require("flash").treesitter() end, mode = { "n", "x", "o" }, desc = "Flash Treesitter" },
			{ "r", function() require("flash").remote() end, mode = "o", desc = "Flash Remote" },
			{ "R", function() require("flash").treesitter_search() end, mode = { "o", "x" }, desc = "Flash Treesitter Search" },
			{ "<c-s>", function() require("flash").toggle() end, mode = "c", desc = "Flash Toggle Search" },
		},
	},
}
