return {
	-- Highlight colors (Hex, RGB, HSL, OKLCH, CSS vars, Tailwind classes)
	{
		"brenoprata10/nvim-highlight-colors",
		event = { "BufReadPost", "BufNewFile" },
		opts = {
			render = "background",
			enable_hex = true,
			enable_short_hex = true,
			enable_rgb = true,
			enable_hsl = true,
			enable_var_usage = true,
			enable_named_colors = false,
			enable_tailwind = true,
			exclude_filetypes = {
				"lazy",
				"mason",
				"help",
				"oil",
				"alpha",
			},
		},
	},

	-- CCC.NVIM (Interactive Color Converter and Picker)
	{
		"uga-rosa/ccc.nvim",
		cmd = { "CccPick", "CccConvert", "CccHighlighterToggle" },
		keys = {
			{ "<leader>cp", "<cmd>CccPick<cr>", desc = "Color picker" },
			{ "<leader>cc", "<cmd>CccConvert<cr>", desc = "Convert color" },
		},
		opts = {
			default_color = "#000000",
			bar_char = "█",
			point_char = "◉",
			point_color = "",
			empty_point_bg = false,
			auto_close = true,
			preserve = false,
			alpha_show = "auto",
			win_opts = {
				relative = "cursor",
				row = 1,
				col = 1,
				style = "minimal",
				border = "rounded",
			},
			recognize = { input = true, output = true },
			highlighter = {
				auto_enable = false,
			},
		},
	},
}
