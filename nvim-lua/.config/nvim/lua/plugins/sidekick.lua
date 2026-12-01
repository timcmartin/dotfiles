return {
	"folke/sidekick.nvim",
	opts = {
		nes = { enabled = false },
		cli = {
			tools = {
				claude = { cmd = { "claude", "--alt-screen", "on" } },
			},
		},
	},
	keys = {
		{
			"<leader>as",
			function()
				require("sidekick.cli").toggle({ name = "claude", focus = true })
			end,
			desc = "Sidekick Toggle CLI",
		},
		{
			"<leader>aS",
			function()
				require("sidekick.cli").select()
			end,
			desc = "Sidekick Select CLI",
		},
		{
			"<leader>aP",
			function()
				require("sidekick.cli").prompt()
			end,
			mode = { "n", "x" },
			desc = "Sidekick Prompts",
		},
		{
			"<leader>ad",
			function()
				require("sidekick.cli").close()
			end,
			desc = "Sidekick Detach Session",
		},
	},
}
