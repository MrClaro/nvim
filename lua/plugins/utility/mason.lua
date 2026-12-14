return {
	{
		"mason-org/mason.nvim",
		cmd = "Mason",
		build = ":MasonUpdate",
		opts = {
			ui = {
				border = "rounded",
				icons = {
					package_installed = "✓",
					package_pending = "➜",
					package_uninstalled = "✗",
				},
			},
		},
	},

	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		event = "VeryLazy",
		dependencies = {
			"mason-org/mason.nvim",
		},
		opts = {
			ensure_installed = {
				-- Formatters
				"prettierd",
				"prettier",
				"stylua",
				"shfmt",
				"ruff",
				"google-java-format",

				-- Linters
				"eslint_d",
				"checkmake",
				"hadolint",
				"ktlint",
				"markdownlint-cli2",

				-- Debuggers
				"codelldb",
				"js-debug-adapter",
				"debugpy",
				"php-debug-adapter",
			},
			run_on_start = false,
		},
	},
}
