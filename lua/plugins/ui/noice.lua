return {
	{
		"folke/noice.nvim",
		event = "VeryLazy",
		dependencies = {
			"MunifTanjim/nui.nvim",
		},
		opts = {
			cmdline = {
				enabled = true,
				view = "cmdline_popup",
			},

			messages = {
				enabled = true,
			},

			popupmenu = {
				enabled = true,
			},

			-- Handled by Snacks.notifier to avoid duplicate vim.notify hijacking
			notify = {
				enabled = false,
			},

			lsp = {
				progress = {
					enabled = false,
				},
				hover = {
					enabled = true,
					silent = true,
				},
				signature = {
					enabled = true,
				},
				override = {
					["vim.lsp.util.convert_input_to_markdown_lines"] = true,
					["vim.lsp.util.stylize_markdown"] = true,
					["cmp.entry.get_documentation"] = false,
				},
			},

			presets = {
				bottom_search = true,
				command_palette = true,
				long_message_to_split = true,
				inc_rename = false,
				lsp_doc_border = true,
			},

			routes = {
				{
					filter = {
						event = "msg_show",
						kind = "",
						find = "written",
					},
					opts = {
						skip = true,
					},
				},
			},
		},
	},
}
