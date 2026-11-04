return {
	"folke/tokyonight.nvim",
	priority = 1000,
	config = function()
		local transparent = true -- set to true if you would like to enable transparency
		---@diagnostic disable-next-line: missing-fields
		require("tokyonight").setup({
			style = "night",
			transparent = transparent,
			styles = {
				sidebars = transparent and "transparent" or "dark",
				floats = transparent and "transparent" or "dark",
			},
			on_highlights = function(hl, c)
				hl.LineNr = { fg = c.comment }
				hl.LineNrAbove = hl.LineNr
				hl.LineNrBelow = hl.LineNr
			end,
		})

		vim.cmd("colorscheme tokyonight")
	end,
}
