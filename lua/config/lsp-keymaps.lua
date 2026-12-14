-- =============================================================================
-- LSP KEYMAPS
-- =============================================================================

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("UserLspKeymaps", {
		clear = true,
	}),
	desc = "Configure LSP keymaps",
	callback = function(event)
		local bufnr = event.buf

		local map = function(mode, lhs, rhs, desc)
			vim.keymap.set(mode, lhs, rhs, {
				buffer = bufnr,
				silent = true,
				desc = desc,
			})
		end

		map("n", "gd", vim.lsp.buf.definition, "Go to definition")
		map("n", "gD", vim.lsp.buf.declaration, "Go to declaration")
		map("n", "gi", vim.lsp.buf.implementation, "Go to implementation")
		map("n", "gr", vim.lsp.buf.references, "References")
		map("n", "gt", vim.lsp.buf.type_definition, "Go to type definition")

		map("n", "K", vim.lsp.buf.hover, "Hover docs")
		map("n", "<leader>k", vim.lsp.buf.signature_help, "Signature help")
		map("n", "<leader>rn", vim.lsp.buf.rename, "Rename symbol")

		map({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, "Code action")

		map("n", "gl", vim.diagnostic.open_float, "Diagnostic float")

		map("n", "<leader>co", function()
			vim.lsp.buf.code_action({
				context = {
					only = {
						"source.organizeImports",
					},
					diagnostics = {},
				},
				apply = true,
			})
		end, "Code: Organize imports")

		map("n", "<C-j>", function()
			vim.diagnostic.jump({
				count = 1,
				float = true,
			})
		end, "Next diagnostic")

		map("n", "<C-k>", function()
			vim.diagnostic.jump({
				count = -1,
				float = true,
			})
		end, "Previous diagnostic")

		map("n", "<leader>cR", "<cmd>lsp restart<cr>", "Restart LSP")
	end,
})
