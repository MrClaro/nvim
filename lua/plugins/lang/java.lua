return {
	"nvim-java/nvim-java",
	ft = { "java" },
	dependencies = {
		"neovim/nvim-lspconfig",
		"mfussenegger/nvim-dap",
	},
	config = function()
		-- JDTLS 1.54.0 requires Java 21..25; prefer a compatible system JDK
		-- when mise/PATH exposes a newer version (e.g. Java 27).
		local jdk_path = nil
		for _, candidate in ipairs({
			"/usr/lib/jvm/java-21-openjdk",
			"/usr/lib/jvm/java-25-openjdk",
			"/usr/lib/jvm/java-24-openjdk",
			"/usr/lib/jvm/java-23-openjdk",
			"/usr/lib/jvm/java-22-openjdk",
		}) do
			if vim.fn.executable(candidate .. "/bin/java") == 1 then
				jdk_path = candidate
				break
			end
		end

		require("java").setup({
			jdk = {
				auto_install = false,
				path = jdk_path,
			},
		})

		vim.lsp.config("jdtls", {
			settings = {
				java = {
					inlayHints = {
						parameterNames = {
							enabled = "all",
							exclusions = {},
						},
					},
					signatureHelp = {
						enabled = true,
					},
				},
			},

			handlers = {
				["workspace/executeClientCommand"] = function(_, _, _, _)
					return {}
				end,
			},
		})

		vim.lsp.enable("jdtls")
	end,
}
