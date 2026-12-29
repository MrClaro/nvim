return {
	"mfussenegger/nvim-lint",
	event = { "BufReadPost", "BufNewFile", "BufWritePost" },
	config = function()
		local lint = require("lint")

		lint.linters_by_ft = {
			javascript = { "eslint_d" },
			typescript = { "eslint_d" },
			javascriptreact = { "eslint_d" },
			typescriptreact = { "eslint_d" },
			dockerfile = { "hadolint" },
			go = { "golangcilint" },
			kotlin = { "ktlint" },
			make = { "checkmake" },
			markdown = { "markdownlint-cli2" },
			php = { "phpcs", "phpstan" },
			sh = { "shellcheck" },
			bash = { "shellcheck" },
			sql = { "sqlfluff" },
		}

		local eslint_configs = {
			".eslintrc",
			".eslintrc.js",
			".eslintrc.cjs",
			".eslintrc.json",
			".eslintrc.yml",
			".eslintrc.yaml",
			"eslint.config.js",
			"eslint.config.mjs",
			"eslint.config.cjs",
			"eslint.config.ts",
			"eslint.config.mts",
			"eslint.config.cts",
		}

		local phpcs_configs = {
			"phpcs.xml",
			"phpcs.xml.dist",
			".phpcs.xml",
			".phpcs.xml.dist",
		}

		local function has_config(bufnr, configs)
			local name = vim.api.nvim_buf_get_name(bufnr)
			local dir = name ~= "" and vim.fs.dirname(name) or vim.fn.getcwd()
			return vim.fs.find(configs, { path = dir, upward = true })[1] ~= nil
		end

		local function resolve_linter_cmd(name)
			local linter = lint.linters[name]
			local cmd = linter and linter.cmd or name
			if type(cmd) == "function" then
				cmd = cmd()
			end
			return cmd
		end

		local group = vim.api.nvim_create_augroup("UserNvimLint", { clear = true })
		vim.api.nvim_create_autocmd({ "BufEnter", "BufWritePost", "InsertLeave" }, {
			group = group,
			callback = function(args)
				if not vim.bo[args.buf].modifiable then
					return
				end

				local ft = vim.bo[args.buf].filetype
				local names = lint.linters_by_ft[ft]
				if not names then
					return
				end

				local active = {}
				for _, name in ipairs(names) do
					local cmd = resolve_linter_cmd(name)
					if cmd and vim.fn.executable(cmd) == 1 then
						if name == "eslint_d" then
							if has_config(args.buf, eslint_configs) then
								table.insert(active, name)
							end
						elseif name == "phpcs" then
							if vim.fn.executable("php") == 1 and has_config(args.buf, phpcs_configs) then
								table.insert(active, name)
							end
						elseif name == "phpstan" then
							if vim.fn.executable("php") == 1 then
								table.insert(active, name)
							end
						elseif name == "sqlfluff" then
							if has_config(args.buf, { ".sqlfluff" }) then
								lint.linters.sqlfluff.args = { "lint", "--format=json", "-" }
							else
								lint.linters.sqlfluff.args = { "lint", "--format=json", "--dialect=ansi", "-" }
							end
							table.insert(active, name)
						else
							table.insert(active, name)
						end
					end
				end

				if #active > 0 then
					lint.try_lint(active)
				end
			end,
		})
	end,
}
