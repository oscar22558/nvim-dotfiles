-- Optional: customize settings (e.g., fallback C/C++ standard)
vim.lsp.config("clangd", {
	cmd = { "clangd", "--background-index", "--clang-tidy" },
	init_options = {
		fallbackFlags = { "--std=c++20" },
	},
})

vim.lsp.enable("clangd")
