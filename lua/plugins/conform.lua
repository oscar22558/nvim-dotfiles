local conform = require("config.conform")
return {
	"stevearc/conform.nvim",
	event = { "BufWritePre" },
	cmd = { "ConformInfo" },
	opts = conform.opts,
	keys = conform.keys,
}
