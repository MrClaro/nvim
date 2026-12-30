-- =============================================================================
-- AUTOCMDS
-- =============================================================================

local augroup = vim.api.nvim_create_augroup

-- =============================================================================
-- HIGHLIGHT YANK
-- =============================================================================

vim.api.nvim_create_autocmd("TextYankPost", {
	group = augroup("UserHighlightYank", { clear = true }),
	desc = "Highlight yanked text",
	callback = function()
		vim.hl.on_yank({ timeout = 200 })
	end,
})

-- =============================================================================
-- FORMATOPTIONS (do not auto-continue comments with o / O)
-- =============================================================================

vim.api.nvim_create_autocmd("FileType", {
	group = augroup("UserFormatOptions", { clear = true }),
	desc = "Disable auto comment continuation on o / O",
	callback = function()
		vim.opt_local.formatoptions:remove({ "o" })
	end,
})

-- =============================================================================
-- RESTORE CURSOR POSITION
-- =============================================================================

vim.api.nvim_create_autocmd("BufReadPost", {
	group = augroup("UserLastCursorPosition", { clear = true }),
	desc = "Restore last cursor position when reopening a file",
	callback = function(event)
		local exclude = { "gitcommit", "gitrebase", "help" }
		local buf = event.buf
		if vim.tbl_contains(exclude, vim.bo[buf].filetype) or vim.b[buf].user_last_loc then
			return
		end
		vim.b[buf].user_last_loc = true
		local mark = vim.api.nvim_buf_get_mark(buf, '"')
		local lcount = vim.api.nvim_buf_line_count(buf)
		if mark[1] > 0 and mark[1] <= lcount then
			pcall(vim.api.nvim_win_set_cursor, 0, mark)
		end
	end,
})

-- =============================================================================
-- AUTO-RELOAD EXTERNAL CHANGES
-- =============================================================================

vim.api.nvim_create_autocmd({ "FocusGained", "TermClose", "TermLeave" }, {
	group = augroup("UserChecktime", { clear = true }),
	desc = "Reload buffers changed externally by CLI agents or tools",
	callback = function()
		if vim.o.buftype ~= "nofile" then
			vim.cmd("checktime")
		end
	end,
})

-- =============================================================================
-- AUTO-RESIZE SPLITS
-- =============================================================================

vim.api.nvim_create_autocmd("VimResized", {
	group = augroup("UserResizeSplits", { clear = true }),
	desc = "Equalize splits when terminal window resizes",
	callback = function()
		local current_tab = vim.fn.tabpagenr()
		vim.cmd("tabdo wincmd =")
		vim.cmd("tabnext " .. current_tab)
	end,
})

-- =============================================================================
-- Export keymaps to markdown
-- =============================================================================

vim.api.nvim_create_user_command("KeymapsExport", function()
	local modes = {
		n = "NORMAL",
		i = "INSERT",
		v = "VISUAL",
		x = "VISUAL BLOCK",
		t = "TERMINAL",
	}

	local lines = {
		"# Neovim Keymaps",
		"",
		"| Mode | Key | Description | Command |",
		"|---|---|---|---|",
	}

	for mode, mode_name in pairs(modes) do
		local maps = vim.api.nvim_get_keymap(mode)

		for _, map in ipairs(maps) do
			local lhs = map.lhs or ""
			local desc = map.desc or ""
			local rhs = map.rhs or ""

			if desc ~= "" then
				rhs = rhs:gsub("\n", " "):gsub("|", "\\|")
				desc = desc:gsub("|", "\\|")
				lhs = lhs:gsub("|", "\\|")

				table.insert(lines, string.format("| %s | `%s` | %s | `%s` |", mode_name, lhs, desc, rhs))
			end
		end
	end

	local path = vim.fn.stdpath("config") .. "/KEYMAPS.md"
	vim.fn.writefile(lines, path)

	vim.notify("Keymaps exported to " .. path, vim.log.levels.INFO)
end, {
	desc = "Export keymaps to KEYMAPS.md",
})

-- =============================================================================
-- Markdown/Text wrapping
-- =============================================================================

vim.api.nvim_create_autocmd("FileType", {
	group = augroup("UserMarkdownText", { clear = true }),
	pattern = {
		"markdown",
		"mdx",
		"text",
		"gitcommit",
	},
	callback = function()
		vim.opt_local.wrap = true
		vim.opt_local.linebreak = true
		vim.opt_local.breakindent = true
		vim.opt_local.showbreak = "↳ "
		vim.opt_local.textwidth = 0
		vim.opt_local.wrapmargin = 0
		vim.opt_local.spell = true
		vim.opt_local.spelllang = { "en_us", "pt_br" }
	end,
})
