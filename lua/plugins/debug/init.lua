return {
	{
		"mfussenegger/nvim-dap",
		dependencies = {
			{
				"rcarriga/nvim-dap-ui",
				lazy = true,
				dependencies = {
					{ "nvim-neotest/nvim-nio", lazy = true },
				},
			},
			{ "jay-babu/mason-nvim-dap.nvim", lazy = true },
			{ "mfussenegger/nvim-dap-python", lazy = true },
			{ "leoluz/nvim-dap-go", lazy = true },
			{ "jbyuki/one-small-step-for-vimkind", lazy = true },
		},

		keys = require("core.debug.keymaps"),

		config = function()
			require("core.debug").setup()
		end,
	},
}
