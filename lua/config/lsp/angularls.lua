local function get_platform()
	local is_win = vim.env.MSYSTEM ~= nil or vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1
	if is_win then
		return "win32"
	elseif vim.fn.has("mac") == 1 then
		return "darwin"
	else
		return "linux"
	end
end

local function get_ngserver_bin()
	return (get_platform() == "win32") and "ngserver.cmd" or "ngserver"
end

local function get_global_node_modules()
	local platform = get_platform()
	local bin = vim.fn.exepath(get_ngserver_bin())
	if bin == "" then
		return ""
	end

	-- Resolve symlinks (on Linux) and normalize slashes
	local real_bin = vim.fs.normalize(vim.uv.fs_realpath(bin) or bin)

	-- On Windows/nvm: .../nvm/v22.14.0/ngserver.cmd -> .../nvm/v22.14.0/node_modules
	if platform == "win32" then
		local win_path = vim.fs.dirname(real_bin) .. "/node_modules"
		return win_path
	end

	-- On Linux: .../lib/node_modules/@angular/language-server/bin/ngserver -> .../lib/node_modules
	return real_bin:match("^(.*[/\\]node_modules)") or ""
end

local project_root = vim.fs.root(0, { "package.json", "angular.json" })
local project_modules = vim.fs.joinpath(project_root, "node_modules")

local global_modules = get_global_node_modules()
local probe_paths = project_modules .. "," .. global_modules

local ngBin = get_ngserver_bin()
local cmd = { ngBin, "--stdio", "--tsProbeLocations", probe_paths, "--ngProbeLocations", probe_paths }

vim.lsp.config("angularls", {
	cmd = cmd,
})
vim.lsp.enable("angularls")
