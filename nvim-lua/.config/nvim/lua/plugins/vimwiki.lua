---@diagnostic disable: undefined-global
return {
	"vimwiki/vimwiki",
	event = { "BufReadPre *.wiki", "BufReadPre *.md" },
	keys = { "<leader>ww", "<leader>wt" },
	init = function()
		local wikis = {}
		if vim.fn.isdirectory(vim.fn.expand("$ONEDRIVE_DIR/Documents/wiki")) == 1 then
			table.insert(wikis, {
				path = "$ONEDRIVE_DIR/Documents/wiki",
				syntax = "markdown",
				ext = ".md",
				name = "Getty",
				diary_caption_level = 0,
			})
		end
		table.insert(wikis, {
			path = "$DROPBOX_DIR/vimwiki/personal",
			path_html = "",
			syntax = "default",
			ext = ".wiki",
			name = "Personal",
			diary_caption_level = 0,
		})
		vim.g.vimwiki_list = wikis
		vim.g.vimwiki_global_ext = 0
		vim.g.vimwiki_ext2syntax = {
			[".md"] = "markdown",
			[".markdown"] = "markdown",
			[".mdown"] = "markdown",
		}
		vim.g.vimwiki_option_nested_syntaxes = {
			["python"] = "python",
			["c++"] = "cpp",
			["ruby"] = "ruby",
			["cmd"] = "sh",
			["bash"] = "sh",
			["slim"] = "sass",
			["markdown"] = "md",
		}
		vim.g.vimwiki_option_automatic_nested_syntaxes = 1
		vim.g.vimwiki_hl_headers = 1
		-- moved highlighting to autocmds.lua to load later
		-- Notes re: links
		-- [[path/to/the/file|friendly title]] will create a file
		-- in the directory.  Without path, defaults to current
		-- A leading / is relative to the wiki root (see wiki README.md):
		-- [[/unisporkal/signin-errors/investigation|Sign-in errors investigation]]
	end,
}
