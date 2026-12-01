return {
	"MeanderingProgrammer/render-markdown.nvim",
	dependencies = { "nvim-treesitter/nvim-treesitter", "nvim-mini/mini.icons" },
	ft = { "markdown", "vimwiki" },
	init = function()
		-- Wiki files are ft=vimwiki, which has no parser of its own; render-markdown
		-- needs one to find tables. LazyVim's FileType handler then starts treesitter
		-- highlighting for anything with a resolvable parser, which would displace
		-- vimwiki's syntax (links, todos, headers) -- so stop the highlighter while
		-- keeping the parser. Scheduled so it lands after LazyVim's own handler.
		vim.treesitter.language.register("markdown", "vimwiki")
		vim.api.nvim_create_autocmd("FileType", {
			group = vim.api.nvim_create_augroup("vimwiki_keep_syntax", { clear = true }),
			pattern = "vimwiki",
			callback = function(ev)
				vim.schedule(function()
					if vim.api.nvim_buf_is_valid(ev.buf) then
						pcall(vim.treesitter.stop, ev.buf)
						vim.bo[ev.buf].syntax = "vimwiki"
					end
				end)
			end,
		})
	end,
	opts = {
		file_types = { "markdown", "vimwiki" },
		pipe_table = {
			preset = "round",
			style = "full",
			cell = "padded",
		},
		code = { style = "full", width = "block", border = "thin", left_pad = 1, right_pad = 1 },
		checkbox = { enabled = true },
	},
}
