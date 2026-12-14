return {
	"goolord/alpha-nvim",
	lazy = false,
	keys = {
		{
			"<leader>ua",
			"<cmd>Alpha<cr>",
			desc = "Open Alpha dashboard",
		},
	},
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local alpha = require("alpha")
		local dashboard = require("alpha.themes.dashboard")
		local ascii_art = {
			"......................................-#%%%%@@@@@@@@@@@%%*=-:.......................................",
			".....................................+%%@@@@@@@@%%##%%%##%%%%%%%%#:.................................",
			"....................................*%@@@@@@%%%##%%@@@@@@@@@@@@@@@%:................................",
			"...................................#%%%@@%%%%%@@@@@@@@@@@@@@@@@@@@%#................................",
			"..................................-%%%%%%%@@@@@@@@@@@@@@@@@@@@@@@@@%:...............................",
			"..................................#%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@*...............................",
			".................................=%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@%...............................",
			"................................=%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@%+-.............................",
			".............................=%@#%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@#@@@@%*........................",
			".........................+@@@@@*%%%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@*@@@@@@@@#:....................",
			"......................+%@@@@@@@+#%@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@@%**%%%@@@@@@%*...................",
			"....................*%@@@@@@@%%++***+*%@@@@@@@@@@@@@@@@@@@@@@@@@@@@##%#%@@@@@@@@%-..................",
			"...................#%@@@@@%%%%%++****+#####%%#*##%%%%#*%####%#*#*#+*%%%@@@@@@@@%#::.................",
			"..................:#%@@%%%%%%%*+*+**######***%%%%*#%%%%*%#%*%%%%%%@%%%@@@@@@@%%*--::................",
			"...................*%@@%%%%%%%%#=*+*###***#%%#*####%%###%%%%%%%#%@@@@@@@@@@%%#=---:.................",
			"....................=#%%%%%%%%@%@@%+=+*##%%*#=+%#%*%@@%%@@%%%%%@@@@@@@@%%%%#+=---:..................",
			".....................:+##%%%%%%%%@%%@@@@@%%#%##*+##+#%@@@@@@@@@@@@@%%%%%#++==--:....................",
			".......................:=*%%%%%%%%%@@@@@@@@@@@@@@@@@@@@@@%%%%@@@@@@%#*++==-::.......................",
			"...........................:=*%@@@%%%%%%%%%%%%%%@@@@@@@@@@@@@@%##*++==-::...........................",
			"................................::-=+*#%%@@@@@@@@@@@@%%###*++=--::..................................",
		}

		-- Header
		dashboard.section.header.val = ascii_art

		local colors = {
			"#7f0000",
		}

		local header_hl = {}
		for i = 1, #ascii_art do
			local group = "AlphaHeader" .. i
			vim.api.nvim_set_hl(0, group, { fg = colors[(i - 1) % #colors + 1] })
			table.insert(header_hl, { { group, 0, #ascii_art[i] } })
		end

		dashboard.section.header.opts = {
			position = "center",
			hl = header_hl,
		}

		-- Recents Options
		_G.recents_menu = function()
			vim.ui.select({
				"󰈞  Recent Files",
				"󰁯  Recent Projects",
			}, {
				prompt = "Recents",
			}, function(choice)
				if not choice then
					return
				end

				if choice:find("Files") then
					require("telescope.builtin").oldfiles()
				else
					Snacks.picker.projects()
				end
			end)
		end

		dashboard.section.buttons.val = {
			dashboard.button("r", "󰄉  Recents", "<cmd>lua recents_menu()<CR>"),
			dashboard.button("b", "󰓩  Buffers", "<cmd>Telescope buffers<CR>"),
			dashboard.button("e", "󰉋  Explore", "<cmd>Oil<CR>"),
			dashboard.button("/", "󰍉  Ripgrep", "<cmd>Telescope live_grep<CR>"),
			dashboard.button("o", "󰒓  Options", "<cmd>e $MYVIMRC<CR>"),
			dashboard.button("p", "󰏖  Plugins", "<cmd>Lazy<CR>"),
			dashboard.button("q", "󰅚  Quit", "<cmd>qa<CR>"),
		}

		for _, btn in ipairs(dashboard.section.buttons.val) do
			btn.opts.hl = "AlphaButtons"
			btn.opts.hl_shortcut = "AlphaShortcut"
		end

		dashboard.section.footer.val = "-O Dev De Chapéu-"
		dashboard.section.footer.opts = {
			hl = "AlphaFooter",
			position = "center",
		}

		dashboard.config.layout = {
			{ type = "padding", val = 2 },
			dashboard.section.header,
			{ type = "padding", val = 2 },
			dashboard.section.buttons,
			{ type = "padding", val = 1 },
			dashboard.section.footer,
		}

		dashboard.config.opts.noautocmd = true
		alpha.setup(dashboard.config)

		-- Return to Alpha when closing the last named buffer (without hijacking Oil/Telescope/Lazy or :enew)
		vim.api.nvim_create_autocmd({ "BufDelete", "BufWipeout" }, {
			group = vim.api.nvim_create_augroup("UserAlphaOnEmpty", { clear = true }),
			callback = function(ev)
				if ev.file == "" or vim.bo[ev.buf].filetype == "alpha" or vim.bo[ev.buf].filetype == "oil" then
					return
				end

				vim.schedule(function()
					local cur = vim.api.nvim_get_current_buf()
					if
						not vim.api.nvim_buf_is_valid(cur)
						or vim.api.nvim_buf_get_name(cur) ~= ""
						or vim.bo[cur].filetype ~= ""
						or vim.bo[cur].buftype ~= ""
						or vim.bo[cur].modified
					then
						return
					end

					local buffers = vim.fn.getbufinfo({ buflisted = 1 })
					for _, buf in ipairs(buffers) do
						if buf.name ~= "" then
							return
						end
					end

					require("alpha").start(false)
				end)
			end,
		})
	end,
}
