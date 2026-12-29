-- =============================================================================
-- FILETYPES
-- =============================================================================

vim.filetype.add({
	extension = {
		astro = "astro",
		mdx = "mdx",
		html = function(path, _)
			if path:match("%.component%.html$") or vim.fs.root(path, { "angular.json", "project.json" }) then
				return "htmlangular"
			end
			return "html"
		end,
	},

	filename = {
		["Podfile"] = "ruby",
		["docker-compose.yml"] = "yaml.docker-compose",
		["docker-compose.yaml"] = "yaml.docker-compose",
		["compose.yml"] = "yaml.docker-compose",
		["compose.yaml"] = "yaml.docker-compose",
	},

	pattern = {
		["docker%-compose%..*%.ya?ml"] = "yaml.docker-compose",
		["compose%..*%.ya?ml"] = "yaml.docker-compose",
	},
})
