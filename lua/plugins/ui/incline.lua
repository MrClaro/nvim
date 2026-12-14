return {
	"b0o/incline.nvim",
	event = "BufReadPre",
	dependencies = {
		"nvim-tree/nvim-web-devicons",
	},
	config = function()
		local helpers = require("incline.helpers")

		require("incline").setup({
			hide = {
				cursorline = false,
				focused_win = false,
				only_win = true,
			},
			window = {
				padding = 0,
				margin = {
					horizontal = 0,
				},
			},
			render = function(props)
				local filename = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(props.buf), ":t")

				if filename == "" then
					filename = "[No Name]"
				end

				local ft_icon, ft_color = require("nvim-web-devicons").get_icon_color(filename)
				local modified = vim.bo[props.buf].modified

				return {
					ft_icon and {
						" ",
						ft_icon,
						" ",
						guibg = ft_color,
						guifg = helpers.contrast_color(ft_color),
					} or "",
					" ",
					{
						filename,
						gui = modified and "bold,italic" or "bold",
					},
					" ",
					guibg = "#111111",
					guifg = "#ffffff",
				}
			end,
		})
	end,
}
