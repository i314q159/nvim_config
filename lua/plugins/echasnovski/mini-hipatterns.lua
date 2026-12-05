-- Highlight hex colors inline (no icons needed)
return {
	"echasnovski/mini.hipatterns",
	opts = function()
		local hipatterns = require("mini.hipatterns")
		return {
			highlighters = {
				hex_color = hipatterns.gen_highlighter.hex_color(),
			},
		}
	end,
}