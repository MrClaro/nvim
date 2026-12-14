return {
	"stevearc/overseer.nvim",
	cmd = {
		"OverseerOpen",
		"OverseerClose",
		"OverseerToggle",
		"OverseerRun",
		"OverseerShell",
		"OverseerTaskAction",
		"OverseerBuild",
	},
	keys = {
		{
			"<leader>Or",
			"<cmd>OverseerRun<cr>",
			desc = "Overseer: Run task",
		},
		{
			"<leader>Ot",
			"<cmd>OverseerToggle<cr>",
			desc = "Overseer: Toggle task list",
		},
		{
			"<leader>Oa",
			"<cmd>OverseerTaskAction<cr>",
			desc = "Overseer: Task action",
		},
		{
			"<leader>Ob",
			"<cmd>OverseerBuild<cr>",
			desc = "Overseer: Build task",
		},
	},
	opts = {
		dap = true,
		task_list = {
			direction = "bottom",
			min_height = 12,
			max_height = 20,
		},
	},
}
