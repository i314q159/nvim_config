-- Minimal statusline, plain text (no Nerd Font icons)
return {
	"echasnovski/mini.statusline",
	opts = { use_icons = false },
	config = function(_, opts)
		local statusline = require("mini.statusline")
		statusline.setup(opts)

		-- Show LSP client names instead of one "+" per client.
		-- Only the "LSP" label is highlighted; the names use the filename color.
		statusline.section_lsp = function(args)
			if statusline.is_truncated(args.trunc_width) then
				return ""
			end

			local names = {}
			for _, client in ipairs(vim.lsp.get_clients({ bufnr = 0 })) do
				names[#names + 1] = client.name
			end
			if #names == 0 then
				return ""
			end

			local _, mode_hl = statusline.section_mode({ trunc_width = 0 })
			return string.format(
				"%%#%s#LSP%%#MiniStatuslineFilename# %s",
				mode_hl,
				table.concat(names, ", ")
			)
		end

		-- Same as the default layout, but LSP sits on the right next to fileinfo
		statusline.config.content.active = function()
			local mode, mode_hl = statusline.section_mode({ trunc_width = 120 })
			local git = statusline.section_git({ trunc_width = 40 })
			local diff = statusline.section_diff({ trunc_width = 75 })
			local diagnostics = statusline.section_diagnostics({ trunc_width = 75 })
			local lsp = statusline.section_lsp({ trunc_width = 75 })
			local filename = statusline.section_filename({ trunc_width = 140 })
			local fileinfo = statusline.section_fileinfo({ trunc_width = 120 })
			local location = statusline.section_location({ trunc_width = 75 })
			local search = statusline.section_searchcount({ trunc_width = 75 })

			return statusline.combine_groups({
				{ hl = mode_hl, strings = { mode } },
				{ hl = "MiniStatuslineDevinfo", strings = { git, diff, diagnostics } },
				"%<",
				{ hl = "MiniStatuslineFilename", strings = { filename, lsp } },
				"%=",
				{ hl = "MiniStatuslineFileinfo", strings = { fileinfo } },
				{ hl = mode_hl, strings = { search, location } },
			})
		end
	end,
}