return {
	"folke/snacks.nvim",
	priority = 1000,
	lazy = false,
	opts = {
		bigfile = { enabled = true },
		quickfile = { enabled = true },
		bufdelete = { enabled = true },
		input = { enabled = true },
		picker = { enabled = true },
		notifier = {
			enabled = true,
			timeout = 3000,
		},
		words = { enabled = true },
		lazygit = { enabled = true },
		terminal = { enabled = true },
		zen = {
			enabled = true,
			toggles = {
				dim = false,
			},
		},
		dashboard = { enabled = false },
		explorer = { enabled = false },
		image = { enabled = false },
	},
	keys = {
		{
			"<leader>lg",
			function()
				Snacks.lazygit()
			end,
			desc = "LazyGit",
		},
		{
			"<leader>lf",
			function()
				Snacks.lazygit.log()
			end,
			desc = "LazyGit log",
		},
		{
			"<leader>lF",
			function()
				Snacks.lazygit.log_file()
			end,
			desc = "LazyGit log current file",
		},
		{
			"<leader>fp",
			function()
				Snacks.picker.projects()
			end,
			desc = "Find projects",
		},
		{
			"<leader>z",
			function()
				Snacks.zen()
			end,
			desc = "Toggle Zen Mode",
		},
		{
			"<leader>un",
			function()
				Snacks.notifier.show_history()
			end,
			desc = "Notification history",
		},
		{
			"<leader>uN",
			function()
				Snacks.notifier.hide()
			end,
			desc = "Dismiss notifications",
		},
	},
}
