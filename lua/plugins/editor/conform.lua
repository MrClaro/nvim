return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },

	keys = {
		{
			"<leader>cf",
			function()
				require("conform").format({
					async = true,
					lsp_format = "fallback",
				})
			end,
			desc = "Format buffer",
		},
	},

	opts = {
		default_format_opts = {
			lsp_format = "fallback",
		},

		formatters_by_ft = {
			javascript = { "prettierd", "prettier", stop_after_first = true },
			typescript = { "prettierd", "prettier", stop_after_first = true },
			javascriptreact = { "prettierd", "prettier", stop_after_first = true },
			typescriptreact = { "prettierd", "prettier", stop_after_first = true },

			css = { "prettierd", "prettier", stop_after_first = true },
			scss = { "prettierd", "prettier", stop_after_first = true },
			html = { "prettierd", "prettier", stop_after_first = true },
			htmlangular = { "prettierd", "prettier", stop_after_first = true },

			json = { "prettierd", "prettier", stop_after_first = true },
			jsonc = { "prettierd", "prettier", stop_after_first = true },
			yaml = { "prettierd", "prettier", stop_after_first = true },
			["yaml.docker-compose"] = { "prettierd", "prettier", stop_after_first = true },
			markdown = { "prettierd", "prettier", stop_after_first = true },

			lua = { "stylua" },

			sh = { "shfmt" },
			bash = { "shfmt" },
			zsh = { "shfmt" },
			fish = { "fish_indent" },

			go = { "goimports", "gofumpt" },
			php = { "pint", "php_cs_fixer", stop_after_first = true },
			python = { "ruff_organize_imports", "ruff_format" },
			rust = { "rustfmt" },
			sql = { "sql_formatter" },
			mysql = { "sql_formatter" },
			plsql = { "sql_formatter" },
			toml = { "tombi" },

			kotlin = { lsp_format = "prefer" },
			java = { lsp_format = "prefer" },
			dart = { "dart_format" },
		},

		format_on_save = function(bufnr)
			local disabled_filetypes = {
				-- java = true,
			}

			if disabled_filetypes[vim.bo[bufnr].filetype] then
				return
			end

			return {
				timeout_ms = 2000,
				lsp_format = "fallback",
			}
		end,

		formatters = {
			shfmt = {
				prepend_args = { "-i", "2", "-ci" },
			},
			pint = {
				condition = function()
					return vim.fn.executable("php") == 1
				end,
			},
			php_cs_fixer = {
				condition = function()
					return vim.fn.executable("php") == 1
				end,
			},
		},
	},
}
