-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")
vim.api.nvim_create_augroup("TrimWhitespace", { clear = true })
vim.api.nvim_create_autocmd("BufWritePre", {
	group = "TrimWhitespace",
	pattern = "*",
	command = [[%s/\s\+$//e | %s/\n\+\%$//e]],
})

-- call with :WikiHeader
vim.api.nvim_create_user_command("WikiHeader", function()
	require("user.wiki_utils").generate_wiki_header()
end, {})

-- Create a new group for wiki diary headers
vim.api.nvim_create_augroup("WikiDiary", { clear = true })
vim.api.nvim_create_autocmd("BufWritePre", {
	group = "WikiDiary",
	pattern = "*/Documents/wiki/diary/*.md",
	callback = function()
		-- Get the current buffer's filename
		local filename = vim.fn.expand("%:t")

		-- Skip if the filename is diary.md
		if filename ~= "diary.md" then
			require("user.wiki_utils").generate_wiki_header()
		end
	end,
	desc = "Generate wiki header for diary entries except for diary.md",
})

local career_src = vim.fn.expand("$ONEDRIVE_DIR/Documents/wiki/career/")
local career_dst = vim.fn.expand("$DROPBOX_DIR/vimwiki/career/")
if vim.env.ONEDRIVE_DIR and vim.env.DROPBOX_DIR and vim.fn.isdirectory(career_dst) == 1 then
	vim.api.nvim_create_autocmd("BufWritePost", {
		group = vim.api.nvim_create_augroup("CareerMirror", { clear = true }),
		pattern = "*/Documents/wiki/career/*",
		callback = function()
			vim.system({ "rsync", "-a", "--delete", "--exclude", ".DS_Store", career_src, career_dst })
		end,
		desc = "Mirror wiki career/ to Dropbox",
	})
end

-- OneDrive's File Provider replaces each file shortly after a save, round-tripping
-- mtime through a double and losing ~64ns. Neovim compares mtime to the nanosecond,
-- so :checktime (FocusGained) warns W12 and the next :w warns W10. When that is the
-- only drift (same size, < 1µs) from Neovim's last read or write, ignore it on :checktime and
-- restore the exact mtime before :w; real external edits still warn.
local ffi = require("ffi")
pcall(ffi.cdef, "struct timespec { int64_t tv_sec; long tv_nsec; };")
pcall(ffi.cdef, "int utimensat(int dirfd, const char *path, const struct timespec times[2], int flags);")
local AT_FDCWD, UTIME_OMIT = -2, -2
local function onedrive_drift_only(buf, path)
	local written = vim.b[buf].onedrive_written
	local st = written and vim.uv.fs_stat(path)
	if not st or st.size ~= written[3] then
		return false
	end
	local drift = (st.mtime.sec - written[1]) * 1e9 + (st.mtime.nsec - written[2])
	return drift ~= 0 and math.abs(drift) < 1000
end
vim.api.nvim_create_augroup("OneDriveMtime", { clear = true })
vim.api.nvim_create_autocmd({ "BufReadPost", "BufWritePost" }, {
	group = "OneDriveMtime",
	pattern = "*/Library/CloudStorage/*",
	callback = function(ev)
		local st = vim.uv.fs_stat(ev.match)
		vim.b[ev.buf].onedrive_written = st and { st.mtime.sec, st.mtime.nsec, st.size } or nil
	end,
	desc = "Record the exact mtime Neovim last read or wrote for a OneDrive file",
})
vim.api.nvim_create_autocmd("FileChangedShell", {
	group = "OneDriveMtime",
	pattern = "*/Library/CloudStorage/*",
	callback = function(ev)
		vim.v.fcs_choice = onedrive_drift_only(ev.buf, vim.api.nvim_buf_get_name(ev.buf)) and "" or "ask"
	end,
	desc = "Ignore OneDrive's sub-microsecond mtime rounding on :checktime",
})
vim.api.nvim_create_autocmd("BufWritePre", {
	group = "OneDriveMtime",
	pattern = "*/Library/CloudStorage/*",
	callback = function(ev)
		local written = vim.b[ev.buf].onedrive_written
		if onedrive_drift_only(ev.buf, ev.match) then
			local times = ffi.new("struct timespec[2]", { { 0, UTIME_OMIT }, { written[1], written[2] } })
			ffi.C.utimensat(AT_FDCWD, ev.match, times, 0)
		end
	end,
	desc = "Undo OneDrive's sub-microsecond mtime rounding so :w doesn't warn",
})

-- Syntax for TodoTxt
vim.api.nvim_create_autocmd({ "BufRead", "BufNewFile" }, {
	pattern = "todo.txt",
	callback = function()
		vim.cmd("set filetype=todotxt")
	end,
})

-- Vimwiki highlights
vim.cmd([[
      hi VimwikiHeader1 guifg=#82aaff
      hi VimwikiHeader2 guifg=#c099ff
      hi VimwikiHeader3 guifg=#c3e88d
      hi VimwikiHeader4 guifg=#ffc777
      hi VimwikiHeader5 guifg=#ff966c
      hi VimwikiLink guifg=#82aaff" gui=underline
      hi VimwikiListTodo guifg=#4fd6be
    ]])
