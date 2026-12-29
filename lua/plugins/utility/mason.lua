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
				"goimports",
				"gofumpt",
				"php-cs-fixer",
				"sql-formatter",

				-- Linters
				"eslint_d",
				"checkmake",
				"hadolint",
				"ktlint",
				"markdownlint-cli2",
				"golangci-lint",
				"phpcs",
				"phpstan",
				"shellcheck",
				"sqlfluff",

				-- Language servers managed outside mason-lspconfig ensure_installed
				"rust-analyzer",

				-- Debuggers
				"codelldb",
				"js-debug-adapter",
				"debugpy",
				"php-debug-adapter",
				"delve",
			},
			run_on_start = false,
		},
	},
}
