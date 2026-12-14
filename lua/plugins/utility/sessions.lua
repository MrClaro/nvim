return {
	"olimorris/persisted.nvim",
	lazy = false,
	keys = {
		{
			"<leader>ss",
			"<cmd>SessionSave<cr>",
			desc = "Session save",
		},
		{
			"<leader>sl",
			"<cmd>SessionLoad<cr>",
			desc = "Session load",
		},
		{
			"<leader>sd",
			"<cmd>SessionDelete<cr>",
			desc = "Session delete",
		},
	},
	opts = {
		save_dir = vim.fn.expand(vim.fn.stdpath("data") .. "/sessions/"),
		command = "VimLeavePre",
		use_git_branch = true,
		autosave = true,
		autoload = true,

		should_save = function()
			-- Do not save empty/dashboard-only sessions
			for _, buf in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
				if buf.name ~= "" and vim.bo[buf.bufnr].buftype == "" then
					return true
				end
			end
			return false
		end,

		on_autoload_no_session = function()
			pcall(function()
				require("alpha").start(true)
			end)
		end,
	},
}
