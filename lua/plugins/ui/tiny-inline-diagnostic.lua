return {
	"rachartier/tiny-inline-diagnostic.nvim",
	event = "LspAttach",
	opts = {
		preset = "modern",
		options = {
			show_source = {
				enabled = true,
			},
			multilines = {
				enabled = true,
				always_show = false,
			},
		},
	},
}
