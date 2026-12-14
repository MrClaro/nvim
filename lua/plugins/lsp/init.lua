return {
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
			"b0o/schemastore.nvim",
		},
		config = function()
			local capabilities = vim.lsp.protocol.make_client_capabilities()
			local ok_blink, blink = pcall(require, "blink.cmp")
			if ok_blink then
				capabilities = blink.get_lsp_capabilities(capabilities)
			end

			-- Required by nvim-ufo when using the "lsp" fold provider
			capabilities.textDocument.foldingRange = {
				dynamicRegistration = false,
				lineFoldingOnly = true,
			}

			-- Apply shared capabilities globally to all LSP servers (Neovim 0.11+ native API)
			vim.lsp.config("*", {
				capabilities = capabilities,
			})

			local servers = require("core.lsp.servers").get_servers()

			for server_name, server_config in pairs(servers) do
				vim.lsp.config(server_name, server_config)
			end

			require("mason-lspconfig").setup({
				ensure_installed = vim.tbl_keys(servers),
				automatic_enable = {
					exclude = {
						"ts_ls", -- Handled by typescript-tools.nvim
						"jdtls", -- Handled by nvim-java
						"rust_analyzer", -- Handled by rustaceanvim
						"stylua", -- Used via conform.nvim, not as LSP
						"biome", -- Only enable explicitly when needed
					},
				},
			})
		end,
	},

	{
		"b0o/schemastore.nvim",
		lazy = true,
	},
}
