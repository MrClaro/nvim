local M = {}

function M.setup()
	local dap = require("dap")

	local adapter_cmd = vim.fn.exepath("js-debug-adapter")
	if adapter_cmd == "" then
		adapter_cmd = vim.fn.stdpath("data") .. "/mason/bin/js-debug-adapter"
	end

	for _, adapter_type in ipairs({ "pwa-node", "pwa-chrome" }) do
		dap.adapters[adapter_type] = {
			type = "server",
			host = "localhost",
			port = "${port}",
			executable = {
				command = adapter_cmd,
				args = { "${port}" },
			},
		}
	end

	for _, language in ipairs({
		"typescript",
		"javascript",
		"typescriptreact",
		"javascriptreact",
	}) do
		dap.configurations[language] = {
			{
				type = "pwa-node",
				request = "launch",
				name = "Launch file",
				program = "${file}",
				cwd = "${workspaceFolder}",
				sourceMaps = true,
				resolveSourceMapLocations = {
					"${workspaceFolder}/**",
					"!**/node_modules/**",
				},
				console = "integratedTerminal",
			},

			{
				type = "pwa-node",
				request = "attach",
				name = "Attach to process",
				processId = require("dap.utils").pick_process,
				cwd = "${workspaceFolder}",
				sourceMaps = true,
			},

			{
				type = "pwa-node",
				request = "launch",
				name = "Launch npm script",
				runtimeExecutable = "npm",
				runtimeArgs = function()
					local script = vim.fn.input("npm script: ", "dev")
					return { "run", script }
				end,
				cwd = "${workspaceFolder}",
				console = "integratedTerminal",
				internalConsoleOptions = "neverOpen",
			},

			{
				type = "pwa-chrome",
				request = "launch",
				name = "Launch Chrome",
				url = function()
					return vim.fn.input("URL: ", "http://localhost:3000")
				end,
				webRoot = "${workspaceFolder}",
				sourceMaps = true,
			},

			{
				type = "pwa-node",
				request = "launch",
				name = "Debug Jest tests",
				runtimeExecutable = "node",
				runtimeArgs = {
					"./node_modules/jest/bin/jest.js",
					"--runInBand",
				},
				rootPath = "${workspaceFolder}",
				cwd = "${workspaceFolder}",
				console = "integratedTerminal",
				internalConsoleOptions = "neverOpen",
			},
		}
	end
end

return M
