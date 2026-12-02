return {
	"anaypurohit0907/superfile.nvim",
	main = "superfile",
	opts = { key = false },
	keys = {
		{
			"<leader>fs",
			function()
				require("superfile").open()
			end,
			desc = "Open/Focus Superfile",
			silent = true,
		},
	},
}
