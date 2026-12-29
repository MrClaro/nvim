local M = {}

function M.get_servers()
	return {
		angularls = {
			filetypes = {
				"typescript",
				"html",
				"typescriptreact",
				"htmlangular",
				"typescript.tsx",
			},
			root_markers = { "angular.json", "nx.json" },
			workspace_required = true,
			on_attach = function(client)
				-- Angular rename can be noisy/buggy in mixed TS/HTML projects.
				client.server_capabilities.renameProvider = false
			end,
		},

		gopls = {
			settings = {
				gopls = {
					gofumpt = true,
					codelenses = {
						gc_details = false,
						generate = true,
						regenerate_cgo = true,
						run_govulncheck = true,
						test = true,
						tidy = true,
						upgrade_dependency = true,
						vendor = true,
					},
					hints = {
						assignVariableTypes = true,
						compositeLiteralFields = true,
						compositeLiteralTypes = true,
						constantValues = true,
						functionTypeParameters = true,
						parameterNames = true,
						rangeVariableTypes = true,
					},
					analyses = {
						nilness = true,
						unusedparams = true,
						unusedwrite = true,
						useany = true,
					},
					usePlaceholders = true,
					completeUnimported = true,
					staticcheck = true,
					semanticTokens = true,
				},
			},
		},

		intelephense = {
			settings = {
				intelephense = {
					telemetry = {
						enabled = false,
					},
					files = {
						maxSize = 5000000,
					},
				},
			},
		},

		lua_ls = {
			settings = {
				Lua = {
					runtime = {
						version = "LuaJIT",
					},
					diagnostics = {
						globals = {
							"vim",
						},
					},
					workspace = {
						checkThirdParty = false,
					},
					telemetry = {
						enable = false,
					},
				},
			},
		},

		jsonls = {
			before_init = function(_, new_config)
				new_config.settings = new_config.settings or {}
				new_config.settings.json = new_config.settings.json or {}
				new_config.settings.json.schemas = new_config.settings.json.schemas or {}
				vim.list_extend(new_config.settings.json.schemas, require("schemastore").json.schemas())
			end,
			settings = {
				json = {
					format = { enable = true },
					validate = { enable = true },
				},
			},
		},

		pyright = {
			settings = {
				pyright = {
					-- Let ruff handle import organization
					disableOrganizeImports = true,
				},
				python = {
					analysis = {
						autoSearchPaths = true,
						diagnosticMode = "openFilesOnly",
						useLibraryCodeForTypes = true,
					},
				},
			},
		},

		ruff = {
			on_attach = function(client)
				-- Avoid duplicate hover popups with pyright
				client.server_capabilities.hoverProvider = false
			end,
		},

		sqls = {
			filetypes = { "sql", "mysql" },
			root_markers = { ".sqls.yml", "config.yml", ".git" },
		},

		yamlls = {
			before_init = function(_, new_config)
				new_config.settings = new_config.settings or {}
				new_config.settings.yaml = new_config.settings.yaml or {}
				new_config.settings.yaml.schemas = vim.tbl_deep_extend(
					"force",
					new_config.settings.yaml.schemas or {},
					require("schemastore").yaml.schemas()
				)
			end,
			settings = {
				redhat = {
					telemetry = { enabled = false },
				},
				yaml = {
					schemaStore = {
						-- Disable built-in schemaStore to use schemastore.nvim
						enable = false,
						url = "",
					},
					format = { enable = true },
					validate = true,
				},
			},
		},

		bashls = {},
		cssls = {},
		docker_compose_language_service = {},
		dockerls = {},
		html = {},
		kotlin_language_server = vim.fn.isdirectory("/usr/lib/jvm/java-21-openjdk") == 1 and {
			cmd_env = {
				JAVA_HOME = "/usr/lib/jvm/java-21-openjdk",
			},
		} or {},
		marksman = {},
		tailwindcss = {},
		tombi = {},
	}
end

return M
