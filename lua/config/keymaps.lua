local telescopeThemes = require("telescope.themes")
local telescopeBuiltin = require("telescope.builtin")

vim.keymap.set("n", "<C-h>", "<C-w>h", { silent = true })
vim.keymap.set("n", "<C-j>", "<C-w>j", { silent = true })
vim.keymap.set("n", "<C-k>", "<C-w>k", { silent = true })
vim.keymap.set("n", "<C-l>", "<C-w>l", { silent = true })

-- Toggle comment for the current line in Normal mode
vim.keymap.set("n", "<leader>/", "gcc", { remap = true, desc = "Toggle comment line" })
vim.keymap.set("n", "<C-/>", "gcc", { remap = true, desc = "Toggle comment line" })

-- Toggle comment for the selected text in Visual mode
vim.keymap.set("v", "<leader>/", "gc", { remap = true, desc = "Toggle comment selection" })
vim.keymap.set("v", "<C-/>", "gc", { remap = true, desc = "Toggle comment selection" })

-- Neotree
vim.keymap.set("n", "<leader>e", "<Cmd>Neotree toggle<CR>")
vim.keymap.set("n", "<leader>nr", "<Cmd>Neotree reveal<CR>", { desc = "Neotree reveal" })

-- Telescope
vim.keymap.set("n", "<leader>ff", telescopeBuiltin.find_files, { desc = "Telescope find files" })
vim.keymap.set("n", "<leader>fg", telescopeBuiltin.live_grep, { desc = "Telescope live grep" })
vim.keymap.set("n", "<leader>fb", telescopeBuiltin.buffers, { desc = "Telescope buffers" })
vim.keymap.set("n", "<leader>fh", telescopeBuiltin.help_tags, { desc = "Telescope help tags" })
-- vim.keymap.set("n", "<leader>fg", ":lua require('telescope').extensions.live_grep_args.live_grep_args()<CR>")
vim.keymap.set("n", "<leader>fr", telescopeBuiltin.resume, { desc = "Telescope resume last picker" })

-- Navigate buffers
vim.keymap.set("n", "<leader>bf", ":bfirst<CR>", { silent = true })
vim.keymap.set("n", "<leader>bl", ":blast<CR>", { silent = true })
vim.keymap.set("n", "<leader>bl", ":blast<CR>", { silent = true })
vim.keymap.set("n", "<leader>bd", ":b#|-bd#<CR>", { desc = "Close buffer, keep split" })
vim.keymap.set("n", "<A-k>", ":bnext<CR>", { silent = true })
vim.keymap.set("n", "<A-j>", ":bprevious<CR>", { silent = true })

vim.keymap.set("n", "<Leader>bn", "<cmd>enew<CR>", { desc = "New buffer" })

-- Navigate Tabs
vim.keymap.set("n", "<A-l>", ":tabnext<CR>", { silent = true })
vim.keymap.set("n", "<A-h>", ":tabprevious<CR>", { silent = true })
vim.keymap.set("n", "<leader>tc", ":tabclose<CR>", { desc = "Close current tab" })
vim.keymap.set("n", "<leader>to", ":tabonly<CR>", { desc = "Close all other tabs" })

-- LazyGit
vim.keymap.set("n", "<leader>glg", "<cmd>LazyGit<cr>", { desc = "LazyGit" })
vim.keymap.set("n", "<leader>gbl", "<cmd>Gitsigns blame_line<cr>", { desc = "Git Blame Pop Up" })
vim.keymap.set("n", "<leader>gbt", "<cmd>Gitsigns toggle_current_line_blame<cr>", { desc = "Git Blame Line Toggle" })

-- oil
vim.keymap.set("n", "<leader>oo", "<CMD>Oil<CR>", { desc = "Open parent directory" })

-- Keymaps for TS/JS specific actions
vim.keymap.set("n", "<leader>lo", "<cmd>TSToolsOrganizeImports<CR>", { desc = "Organize Imports" })
vim.keymap.set("n", "<leader>li", "<cmd>TSToolsAddMissingImports<CR>", { desc = "Add Missing Imports" })
vim.keymap.set("n", "<leader>lr", "<cmd>TSToolsRemoveUnused<CR>", { desc = "Remove Unused Variables" })
vim.keymap.set("n", "<leader>lf", "<cmd>TSToolsFixAll<CR>", { desc = "Fix All TS Errors" })

-- Keymaps for python

-- regex search in file, automatically start forward and backward searches in Very Magic mode
vim.keymap.set("n", "/", "/\\v", { desc = "Search Forward (Very Magic)" })
vim.keymap.set("n", "?", "?\\v", { desc = "Search Backward (Very Magic)" })

-- Terminal
vim.keymap.set("n", "<leader>wt", ":terminal<CR>", { desc = "Open terminal" })
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { desc = "Exit terminal mode" })

-- go to
-- vim.keymap.set("n", "grr", require("telescope.builtin").lsp_references, { desc = "Telescope LSP References" })
-- vim.keymap.set("n", "grd", telescopeBuiltin.lsp_definitions, { buffer = bufnr, desc = "Telescope LSP Definitions" })
vim.api.nvim_create_autocmd("LspAttach", {
	callback = function(args)
		local bufnr = args.buf
		local builtin = require("telescope.builtin")

		vim.keymap.set("n", "K", vim.lsp.buf.hover, { buffer = bufnr, desc = "LSP Hover Info" })
		vim.keymap.set("n", "grr", builtin.lsp_references, { buffer = bufnr, desc = "Telescope LSP References" })
		vim.keymap.set("n", "grd", builtin.lsp_definitions, { buffer = bufnr, desc = "Telescope LSP Definitions" })
		vim.keymap.set(
			"n",
			"gri",
			builtin.lsp_implementations,
			{ buffer = bufnr, desc = "Telescope LSP Implementations" }
		)
		vim.keymap.set(
			"n",
			"grs",
			builtin.lsp_document_symbols,
			{ buffer = bufnr, desc = "Telescope Document Symbols" }
		)
	end,
})

-- refactor
-- vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename variable" })

-- error
vim.keymap.set("n", "gre", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

-- hover
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "LSP hover documentation" })
-- Paste last yanked text, ignoring recent deletes/changes
vim.keymap.set({ "n", "v" }, "p", '"0p', { desc = "Paste last yanked text" })
vim.keymap.set({ "n", "v" }, "P", '"0P', { desc = "Paste last yanked text (before)" })

-- Optional: Keep original 'p' functionality on a secondary key if needed
vim.keymap.set({ "n", "v" }, "<leader>p", "p", { desc = "Paste from unnamed register (includes deletes)" })

-- Copy selection to system clipboard with Ctrl+Shift+C (Visual mode)
vim.keymap.set({ "n", "v" }, "<M-y>", '"+y', { desc = "Copy to system clipboard" })

-- Paste from system clipboard with Ctrl+Shift+V (Normal & Visual modes)
vim.keymap.set({ "n", "v" }, "<M-p>", '"+p', { desc = "Paste from system clipboard" })

-- Paste from system clipboard with Ctrl+Shift+V while typing (Insert mode)
vim.keymap.set("i", "<M-p>", "<C-r>+", { desc = "Paste from system clipboard inline" })

-- overseer
vim.keymap.set("n", "<leader>to", "<cmd>OverseerToggle<cr>", { desc = "Toggle Overseer" })
vim.keymap.set("n", "<leader>ta", "<cmd>OverseerTaskAction<cr>", { desc = "Overseer Task Action" })
vim.keymap.set("n", "<leader>tr", "<cmd>OverseerRun<cr>", { desc = "Overseer Run" })

-- Java Debug controls
vim.keymap.set("n", "<F5>", require("dap").continue, { desc = "Debug: Start/Continue" })
vim.keymap.set("n", "<F10>", require("dap").step_over, { desc = "Debug: Step Over" })
vim.keymap.set("n", "<F11>", require("dap").step_into, { desc = "Debug: Step Into" })
vim.keymap.set("n", "<F12>", require("dap").step_out, { desc = "Debug: Step Out" })
vim.keymap.set("n", "<leader>db", require("dap").toggle_breakpoint, { desc = "Debug: Toggle Breakpoint" })

vim.keymap.set("n", "<C-u>", "10<C-u>", { desc = "Scroll up 15 lines and center" })
vim.keymap.set("n", "<C-d>", "10<C-d>", { desc = "Scroll down 15 lines and center" })
