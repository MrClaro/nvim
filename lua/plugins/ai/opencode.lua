return {
	"nickjvandyke/opencode.nvim",
	version = "*",
	cmd = {
		"Opencode",
	},
	dependencies = {
		{
			"folke/snacks.nvim",
			optional = true,
			opts = {
				input = {},
				picker = {
					actions = {
						opencode_send = function(...)
							return require("opencode").snacks_picker_send(...)
						end,
					},
					win = {
						input = {
							keys = {
								["<a-a>"] = {
									"opencode_send",
									mode = { "n", "i" },
								},
							},
						},
					},
				},
			},
		},
	},
	init = function()
		---@type opencode.Opts
		vim.g.opencode_opts = {}
		vim.o.autoread = true
	end,
	keys = {
		{
			"<leader>oa",
			function()
				require("opencode").ask("@this: ", { submit = true })
			end,
			mode = { "n", "x" },
			desc = "OpenCode: Ask about this",
		},
		{
			"<leader>oA",
			function()
				require("opencode").ask()
			end,
			mode = { "n", "x" },
			desc = "OpenCode: Ask",
		},
		{
			"<leader>os",
			function()
				require("opencode").select()
			end,
			mode = { "n", "x" },
			desc = "OpenCode: Select action",
		},
		{
			"<leader>ot",
			function()
				require("opencode").toggle()
			end,
			mode = { "n", "t" },
			desc = "OpenCode: Toggle",
		},
		{
			"<leader>oo",
			function()
				return require("opencode").operator("@this ")
			end,
			mode = { "n", "x" },
			expr = true,
			desc = "OpenCode: Add range",
		},
		{
			"<leader>ol",
			function()
				return require("opencode").operator("@this ") .. "_"
			end,
			mode = "n",
			expr = true,
			desc = "OpenCode: Add line",
		},
		{
			"<leader>ou",
			function()
				require("opencode").command("session.half.page.up")
			end,
			mode = "n",
			desc = "OpenCode: Scroll up",
		},
		{
			"<leader>od",
			function()
				require("opencode").command("session.half.page.down")
			end,
			mode = "n",
			desc = "OpenCode: Scroll down",
		},
	},
}
