return {
	opts = function()
		local is_win = vim.env.MSYSTEM ~= nil or vim.fn.has("win32") == 1
		local null_path = is_win and "NUL" or "/dev/null"

		local prettier_base = {}
		if is_win then
			prettier_base.command = "C:\\PROGRA~1\\nodejs\\prettier.cmd"
		end

		return {
			formatters_by_ft = {
				-- prettier
				javascript = { "prettier" },
				typescript = { "prettier" },
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				json = { "prettier" },
				jsonc = { "prettier" },
				html = { "prettier" },
				htmlangular = { "prettier", stop_after_first = true },
				css = { "prettier" },
				scss = { "prettier" },
				yaml = { "prettier" },
				markdown = { "prettier", "injected" },
				-- shfmt
				sh = { "shfmt" },
				bash = { "shfmt" },
				zsh = { "shfmt" },
				-- lua
				lua = { "stylua" },
				-- python
				python = { "ruff_organize_imports", "ruff_format" },
				-- c/c++
				c = { "clang-format" },
				cpp = { "clang-format" },
			},
			format_on_save = {
				timeout_ms = 10000,
				lsp_fallback = true,
			},
			formatters = {
				injected = {
					options = {
						ignore_errors = true,
						lang_to_formatters = {
							json = { "prettier" },
						},
					},
				},
				prettier = prettier_base,
				prettier_force = vim.tbl_extend(
					"force",
					prettier_base,
					{ inherit = "prettier", prepend_args = { "--ignore-path", null_path } }
				),
			},
		}
	end,
	keys = {
		{
			-- Manual format keybinding
			"<leader>cf",
			function()
				require("conform").format({ async = true, lsp_format = "fallback", formatters = { "prettier_force" } })
			end,
			mode = { "n", "v" },
			desc = "Force Format buffer (bypass ignore)",
		},
	},
}
