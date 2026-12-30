-- =============================================================================
-- KEYMAPS
-- =============================================================================

local map = vim.keymap.set

local opts = {
	noremap = true,
	silent = true,
}

-- Clear Neovim 0.11+ default global gr* LSP mappings so `gr` has no prefix lag
for _, lhs in ipairs({ "gra", "gri", "grn", "grr", "grt", "grx" }) do
	pcall(vim.keymap.del, "n", lhs)
end
pcall(vim.keymap.del, "x", "gra")

-- =============================================================================
-- NAVIGATION
-- =============================================================================

map("n", "<C-d>", "<C-d>zz", opts)
map("n", "<C-u>", "<C-u>zz", opts)

map("n", "J", "mzJ`z", opts)

map("n", "{", "{zz", opts)
map("n", "}", "}zz", opts)
map("n", "n", "nzzzv", opts)
map("n", "N", "Nzzzv", opts)

map("i", "jk", "<Esc>", opts)
map("i", "jj", "<Esc>", opts)
map("i", "<C-c>", "<Esc>", opts)

map("n", "Q", "<nop>", opts)
map("n", "<Esc>", "<cmd>nohlsearch<cr>", opts)

-- =============================================================================
-- YANK / DELETE / PASTE
-- =============================================================================

map("n", "x", '"_x', opts)

map({ "n", "v" }, "<leader>D", '"_D', {
	desc = "Delete line without yanking",
})

map({ "n", "v" }, "<leader>C", '"_C', {
	desc = "Change line without yanking",
})

map("n", "<leader>p", '"0p', {
	desc = "Paste from yank register",
})

map("n", "<leader>P", '"0P', {
	desc = "Paste before from yank register",
})

map("x", "<leader>p", [["_dP]], {
	desc = "Paste without replacing register",
})

-- =============================================================================
-- EDITING
-- =============================================================================

map("n", "<C-s>", "<cmd>w<cr>", {
	desc = "Save file",
})

map("n", "<leader>sn", "<cmd>noautocmd w<cr>", {
	desc = "Save without formatting",
})

map("n", "<leader>rw", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], {
	desc = "Replace word under cursor",
})

map("n", "=ap", "ma=ap'a", {
	desc = "Reindent paragraph",
})

-- Use remap = true so + / - delegate to dial.nvim's <C-a> / <C-x>
map("n", "+", "<C-a>", {
	remap = true,
	desc = "Increment number",
})

map("n", "-", "<C-x>", {
	remap = true,
	desc = "Decrement number",
})

map("n", "<leader>va", "ggVG", {
	desc = "Select all",
})

map("n", "<M-o>", "o<Esc>^Da", {
	desc = "Add blank line below",
})

map("n", "<M-O>", "O<Esc>^Da", {
	desc = "Add blank line above",
})

map("n", "<leader>vw", "<cmd>set wrap!<cr>", {
	desc = "Toggle line wrap",
})

map("n", "<leader>x", "<cmd>silent !chmod +x %<cr>", {
	desc = "chmod +x current file",
})

map("n", "<leader>cS", "<cmd>source %<cr>", {
	desc = "Source current file",
})

-- =============================================================================
-- WINDOWS
-- =============================================================================

map("n", "ss", "<cmd>split<cr>", {
	desc = "Horizontal split",
})

map("n", "sv", "<cmd>vsplit<cr>", {
	desc = "Vertical split",
})

-- Avoid using sh because it conflicts with surround-style workflows.
map("n", "<leader>wh", "<C-w>h", {
	desc = "Move to left window",
})

map("n", "<leader>wj", "<C-w>j", {
	desc = "Move to lower window",
})

map("n", "<leader>wk", "<C-w>k", {
	desc = "Move to upper window",
})

map("n", "<leader>wl", "<C-w>l", {
	desc = "Move to right window",
})

map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-l>", "<C-w>l", opts)
map("t", "<C-h>", "<C-\\><C-n><C-w>h", {
	desc = "Move to left window from terminal",
})
map("t", "<C-l>", "<C-\\><C-n><C-w>l", {
	desc = "Move to right window from terminal",
})

map("n", "<Up>", "<cmd>resize -2<cr>", {
	desc = "Resize window up",
})

map("n", "<Down>", "<cmd>resize +2<cr>", {
	desc = "Resize window down",
})

map("n", "<Left>", "<cmd>vertical resize -2<cr>", {
	desc = "Resize window left",
})

map("n", "<Right>", "<cmd>vertical resize +2<cr>", {
	desc = "Resize window right",
})

-- =============================================================================
-- VISUAL MODE
-- =============================================================================

map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)

map("v", "J", ":m '>+1<cr>gv=gv", {
	desc = "Move selection down",
})

map("v", "K", ":m '<-2<cr>gv=gv", {
	desc = "Move selection up",
})

-- =============================================================================
-- QUICKFIX / LOCATION LIST
-- =============================================================================

map("n", "<C-n>", "<cmd>cnext<cr>zz", {
	desc = "Quickfix next",
})

map("n", "<C-p>", "<cmd>cprev<cr>zz", {
	desc = "Quickfix previous",
})

map("n", "<A-n>", "<cmd>lnext<cr>zz", {
	desc = "Location list next",
})

map("n", "<A-p>", "<cmd>lprev<cr>zz", {
	desc = "Location list previous",
})

-- =============================================================================
-- BUFFERS
-- =============================================================================

local function delete_buf()
	if _G.Snacks and Snacks.bufdelete then
		Snacks.bufdelete()
	else
		vim.cmd("bdelete")
	end
end

map("n", "<leader>q", delete_buf, {
	desc = "Close buffer",
})

map("n", "<leader>bd", delete_buf, {
	desc = "Close buffer",
})

map("n", "<leader>bn", "<cmd>enew<cr>", {
	desc = "New buffer",
})

map("n", "<leader>bh", function()
	local current = vim.fn.bufnr("%")
	local buffers = vim.fn.getbufinfo({ buflisted = 1 })

	for _, buf in ipairs(buffers) do
		if buf.bufnr < current then
			if _G.Snacks and Snacks.bufdelete then
				Snacks.bufdelete(buf.bufnr)
			else
				pcall(vim.cmd, "bd " .. buf.bufnr)
			end
		end
	end
end, {
	desc = "Close buffers to the left",
})

map("n", "<leader>bl", function()
	local current = vim.fn.bufnr("%")
	local buffers = vim.fn.getbufinfo({ buflisted = 1 })

	for _, buf in ipairs(buffers) do
		if buf.bufnr > current then
			if _G.Snacks and Snacks.bufdelete then
				Snacks.bufdelete(buf.bufnr)
			else
				pcall(vim.cmd, "bd " .. buf.bufnr)
			end
		end
	end
end, {
	desc = "Close buffers to the right",
})

map("n", "<leader>bo", function()
	if _G.Snacks and Snacks.bufdelete then
		Snacks.bufdelete.other()
	else
		local current = vim.fn.bufnr("%")
		for _, buf in ipairs(vim.fn.getbufinfo({ buflisted = 1 })) do
			if buf.bufnr ~= current then
				pcall(vim.cmd, "bd " .. buf.bufnr)
			end
		end
	end
end, {
	desc = "Close all other buffers",
})
