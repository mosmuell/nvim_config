-- Put the active/local venv's executables first on $PATH, so LSP servers and
-- tools (ruff, mypy, ...) installed in the project venv are picked up.
local venv = require("utils.paths").get_venv_or_local_venv_dir()
if venv then
  local is_win = vim.fn.has("win32") == 1
  local bin = vim.fs.joinpath(venv, is_win and "Scripts" or "bin")
  vim.env.PATH = bin .. (is_win and ";" or ":") .. vim.env.PATH
end
