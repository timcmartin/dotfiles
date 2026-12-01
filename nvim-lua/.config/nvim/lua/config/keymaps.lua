-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here
vim.keymap.set("i", "jj", "<ESC>", { silent = true })
-- Cannot use 'jj' in terminal mode because it interferes with Lazygit navigation
vim.keymap.set("t", "<ESC>", "<C-\\><C-n>", { noremap = true, silent = true, desc = "Exit terminal mode" })
-- Formatting Convenience
vim.keymap.set("n", "<leader>txt", ":set ft=txt<CR>", {})
vim.keymap.set("n", "<leader>md", ":set ft=markdown<CR>", {})
vim.keymap.set("n", "<localleader>js", ":set ft=javascript<CR>", {})
-- DateTime
vim.keymap.set("i", "<F5>", '<C-R>=strftime("%b %d, %Y")<CR>', {})
-- Managing Tabs & Navigation
vim.keymap.set({ "n", "v" }, "<leader>tn", "<Cmd>tabnew<CR>", {})
vim.keymap.set({ "n", "v" }, "<leader>to", "<Cmd>tabonly<CR>", {})
vim.keymap.set({ "n", "v" }, "<leader>tc", "<Cmd>tabclose<CR>", {})
vim.keymap.set({ "n", "v" }, "<leader>tm", ":<C-u>tabmove<space>", {})
vim.keymap.set("n", "th", ":tabfirst<CR>", {})
vim.keymap.set("n", "tj", ":tabnext<CR>", {})
vim.keymap.set("n", "tk", ":tabprev<CR>", {})
vim.keymap.set("n", "tl", ":tablast<CR>", {})
vim.keymap.set("n", "td", ":tabclose<CR>", {})
-- Relative Filename
vim.keymap.set("n", "<leader>fn", function()
	local relpath = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(0), ":.")
	vim.fn.setreg("+", relpath)
	print("Copied: " .. relpath)
end, {})
-- Absolute Filename
vim.keymap.set("n", "<leader>fa", function()
	local abspath = vim.api.nvim_buf_get_name(0)
	vim.fn.setreg("+", abspath)
	print("Copied: " .. abspath)
end, {})
-- Wiki File Link to Current File / Folder
local function yank_wiki_link(dir_only)
	local bufname = vim.api.nvim_buf_get_name(0)
	if bufname == "" then
		vim.notify("Buffer has no file name", vim.log.levels.WARN)
		return
	end
	local path = vim.fn.fnamemodify(bufname, dir_only and ":p:h" or ":p")
	local home = vim.uv.os_homedir()
	path = path:gsub("^" .. vim.pesc(home) .. "/", "~/")
	local link = string.format("[[file:%s]]", path)
	vim.fn.setreg("+", link)
	print("Copied: " .. link)
end
vim.keymap.set("n", "<leader>fl", function()
	yank_wiki_link(false)
end, { desc = "Yank wiki file link (file)" })
vim.keymap.set("n", "<leader>fL", function()
	yank_wiki_link(true)
end, { desc = "Yank wiki file link (folder)" })
-- Vimwiki Diary Note
vim.keymap.set({ "n", "v" }, "<leader>dd", ":<C-u>VimwikiMakeDiaryNote", {})
-- Resize
vim.keymap.set("n", "<leader><Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
vim.keymap.set("n", "<leader><Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
vim.keymap.set("n", "<leader><Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })
vim.keymap.set("n", "<leader><Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
vim.keymap.set(
	"n",
	"<leader>js",
	":r ~/.dotfiles/boilerplate/javascriptreact.txt<CR>",
	{ noremap = true, silent = true }
)
if vim.fn.isdirectory(vim.fn.expand("$ONEDRIVE_DIR/Documents/wiki")) == 1 then
	-- Open Getty Diary
	vim.keymap.set(
		"n",
		"<localleader>gd",
		":e $ONEDRIVE_DIR/Documents/wiki/diary/diary.md<CR>",
		{ noremap = true, silent = true }
	)
	-- Open Getty Index
	vim.keymap.set(
		"n",
		"<localleader>gi",
		":e $ONEDRIVE_DIR/Documents/wiki/index.md<CR>",
		{ noremap = true, silent = true }
	)
end
local wiki = vim.fn.expand("$ONEDRIVE_DIR/Documents/wiki")
if vim.env.ONEDRIVE_DIR and vim.fn.isdirectory(wiki) == 1 then
	local function explorer_at(dir, toggle)
		local picker = Snacks.picker.get({ source = "explorer" })[1]
		if not picker then
			return Snacks.explorer({ cwd = dir })
		end
		if toggle and picker:cwd() == dir then
			dir = vim.fn.getcwd()
		end
		picker:set_cwd(dir)
		picker:find()
		picker:focus()
	end

	local bookmarks = {
		{ "Wiki", wiki },
		{ "Unisporkal", wiki .. "/unisporkal" },
		{ "Sales Tools", wiki .. "/sales-tools" },
		{ "General", wiki .. "/general" },
		{ "Diary", wiki .. "/diary" },
	}

	vim.keymap.set("n", "<localleader>we", function()
		explorer_at(wiki, true)
	end, { desc = "Explorer: toggle wiki / project root" })
	vim.keymap.set("n", "<localleader>wp", function()
		explorer_at(vim.fn.getcwd())
	end, { desc = "Explorer: project root" })
	vim.keymap.set("n", "<localleader>wb", function()
		vim.ui.select(bookmarks, {
			prompt = "Wiki bookmark",
			format_item = function(b)
				return b[1]
			end,
		}, function(b)
			if b then
				explorer_at(b[2])
			end
		end)
	end, { desc = "Explorer: wiki bookmarks" })
	vim.keymap.set("n", "<localleader>wf", function()
		Snacks.picker.files({ cwd = wiki })
	end, { desc = "Wiki files" })
	vim.keymap.set("n", "<localleader>wg", function()
		Snacks.picker.grep({ cwd = wiki })
	end, { desc = "Wiki grep" })
end
-- Unused Buffers
vim.keymap.set("n", "<localleader>b", function()
	local curbufnr = vim.api.nvim_get_current_buf()
	local buflist = vim.api.nvim_list_bufs()
	for _, bufnr in ipairs(buflist) do
		if vim.bo[bufnr].buflisted and bufnr ~= curbufnr and (vim.fn.getbufvar(bufnr, "bufpersist") ~= 1) then
			vim.cmd("bd " .. tostring(bufnr))
		end
	end
end, { silent = true, desc = "Close unused buffers" })
-- Yank Diagnostic Error
vim.keymap.set(
	"n",
	"<localleader>e",
	[[:lua YankDiagnosticError()<CR>]],
	{ noremap = true, silent = true, desc = "Copy error" }
)
function YankDiagnosticError()
	vim.diagnostic.open_float()
	vim.diagnostic.open_float()
	local win_id = vim.fn.win_getid() -- get the window ID of the floating window
	vim.cmd("normal! j") -- move down one row
	vim.cmd("normal! VG") -- select everything from that row down
	vim.cmd("normal! y") -- yank selected text
	vim.api.nvim_win_close(win_id, true) -- close the floating window by its ID
end
-- Other.nvim
vim.keymap.set("n", "<localleader>of", "<cmd>:OtherVSplit<CR>", { noremap = true, silent = true })
vim.keymap.set("n", "<leader>rp", function()
	-- Convert a UniAdmin route to a grep pattern
	local line = vim.api.nvim_get_current_line()
	-- First escape slashes, then replace :parameters with .*
	line = line:gsub("/", "\\/"):gsub(":[^/]+", ".*")
	vim.api.nvim_set_current_line(line)
end, { desc = "Convert route to pattern" })
-- Gitlab
vim.keymap.set("n", "<leader>rg", function()
	local prefix = vim.fn.expand("~/src/getty/unisporkal/misc_admin/")
	local base_url = "https://gitlab.getty.cloud/unisporkal-sox/uniadmin/-/blob/master/"
	local line = vim.api.nvim_get_current_line()
	local path = line
	if vim.startswith(line, prefix) then
		path = line:sub(#prefix + 1)
	end
	local url = base_url .. path
	vim.api.nvim_set_current_line(url)

	-- Open in browser
	local open_cmd
	if vim.fn.has("mac") == 1 then
		open_cmd = { "open", url }
	elseif vim.fn.has("unix") == 1 then
		open_cmd = { "xdg-open", url }
	elseif vim.fn.has("win32") == 1 then
		open_cmd = { "start", url }
	end
	if open_cmd then
		vim.fn.jobstart(open_cmd, { detach = true })
	end

	-- Copy to clipboard
	vim.fn.setreg("+", url)
end, { desc = "Convert local path to GitLab URL, open in browser, and copy to clipboard" })
-- Obsidian wiki link
vim.keymap.set("n", "<leader>rw", function()
	local line = vim.api.nvim_get_current_line()
	-- Keep any leading indentation / list marker outside the link
	local prefix, rest = line:match("^(%s*[-*+]?%s*)(.*)$")
	local path = vim.trim(rest):gsub("%.md$", ""):gsub("^.*/Documents/wiki/", ""):gsub("^/", "")
	local name = path:match("([^/]+)/index$") or path:match("([^/]+)$") or path
	local label = name:gsub("[-_]", " "):gsub("(%a[%w']*)", function(word)
		return word:sub(1, 1):upper() .. word:sub(2)
	end)
	local link = "[[/" .. path .. "|" .. label .. "]]"
	vim.api.nvim_set_current_line(prefix .. link)
	vim.fn.setreg("+", link)
end, { desc = "Convert wiki path to root-relative wiki link and copy to clipboard" })
-- TODO.txt
vim.keymap.set("n", "<leader>te", function()
	local path = vim.fn.expand("$DROPBOX_DIR/Apps/Todotxt+/todo.txt")
	vim.cmd("vsplit " .. vim.fn.fnameescape(path))
end, { noremap = true, silent = true, desc = "Open todo.txt in vsplit" })
-- lsp
vim.keymap.set("n", "<localleader>rn", vim.lsp.buf.rename, {})
