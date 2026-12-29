return {
	"nvim-neotest/neotest",
	dependencies = {
		"nvim-neotest/nvim-nio",
		"nvim-lua/plenary.nvim",
		"nvim-treesitter/nvim-treesitter",
		"marilari88/neotest-vitest",
		"nvim-neotest/neotest-jest",
		"nvim-neotest/neotest-python",
		"fredrikaverpil/neotest-golang",
		"olimorris/neotest-phpunit",
	},
	keys = {
		{
			"<leader>Tt",
			function()
				require("neotest").run.run()
			end,
			desc = "Test: Run nearest",
		},
		{
			"<leader>Tf",
			function()
				require("neotest").run.run(vim.fn.expand("%"))
			end,
			desc = "Test: Run file",
		},
		{
			"<leader>Ta",
			function()
				require("neotest").run.run(vim.fn.getcwd())
			end,
			desc = "Test: Run all",
		},
		{
			"<leader>Td",
			function()
				require("neotest").run.run({ strategy = "dap" })
			end,
			desc = "Test: Debug nearest",
		},
		{
			"<leader>Ts",
			function()
				require("neotest").summary.toggle()
			end,
			desc = "Test: Toggle summary",
		},
		{
			"<leader>To",
			function()
				require("neotest").output.open({ enter = true, auto_close = true })
			end,
			desc = "Test: Show output",
		},
		{
			"<leader>TO",
			function()
				require("neotest").output_panel.toggle()
			end,
			desc = "Test: Toggle output panel",
		},
		{
			"<leader>Tw",
			function()
				require("neotest").watch.toggle(vim.fn.expand("%"))
			end,
			desc = "Test: Watch file",
		},
		{
			"<leader>TS",
			function()
				require("neotest").run.stop()
			end,
			desc = "Test: Stop",
		},
	},
	config = function()
		local adapters = {
			require("neotest-vitest"),
			require("neotest-jest")({
				jestCommand = "npm test --",
			}),
			require("neotest-python")({
				dap = { justMyCode = false },
			}),
			require("neotest-golang"),
			require("neotest-phpunit"),
		}

		local ok_rust, rust_adapter = pcall(require, "rustaceanvim.neotest")
		if ok_rust then
			table.insert(adapters, rust_adapter)
		end

		require("neotest").setup({
			adapters = adapters,
			status = { virtual_text = true },
			output = { open_on_run = true },
		})
	end,
}
