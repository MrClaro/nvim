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
			kotlin = { "ktlint" },
			make = { "checkmake" },
			markdown = { "markdownlint-cli2" },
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

		local function has_eslint_config(bufnr)
			local name = vim.api.nvim_buf_get_name(bufnr)
			local dir = name ~= "" and vim.fs.dirname(name) or vim.fn.getcwd()
			return vim.fs.find(eslint_configs, { path = dir, upward = true })[1] ~= nil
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
					if name == "eslint_d" then
						if has_eslint_config(args.buf) and vim.fn.executable("eslint_d") == 1 then
							table.insert(active, name)
						end
					elseif vim.fn.executable(name) == 1 then
						table.insert(active, name)
					end
				end

				if #active > 0 then
					lint.try_lint(active)
				end
			end,
		})
	end,
}
