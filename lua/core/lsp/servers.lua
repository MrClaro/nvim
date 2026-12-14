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

		cssls = {},
		docker_compose_language_service = {},
		dockerls = {},
		html = {},
		kotlin_language_server = vim.fn.isdirectory("/usr/lib/jvm/java-21-openjdk") == 1
				and {
					cmd_env = {
						JAVA_HOME = "/usr/lib/jvm/java-21-openjdk",
					},
				}
			or {},
		marksman = {},
		pyright = {},
		tailwindcss = {},
	}
end

return M
