vim.lsp.config("basedpyright", {
	settings = {
		basedpyright = {
			analysis = {
				typeCheckingMode = "standard", -- Options: "off", "basic", "standard", "strict", "all"
				autoSearchPaths = true,
				useLibraryCodeForTypes = true,
				diagnosticMode = "openFilesOnly",
				inlayHints = {
					callArgumentNames = true,
				},
			},
		},
	},

	before_init = function(_, config)
		local venv_python = vim.fs.joinpath(config.root_dir, ".venv", "bin", "python")
		if vim.uv.fs_stat(venv_python) then
			config.settings = vim.tbl_deep_extend("force", config.settings or {}, {
				python = { pythonPath = venv_python },
			})
		end
	end,
})

vim.lsp.enable("basedpyright")
