local M = {}

---Returns `.venv` or `venv` in the current working directory, if it exists.
---@return string?
function M.get_local_venv_dir()
  for _, name in ipairs({ ".venv", "venv" }) do
    local path = vim.fs.joinpath(vim.fn.getcwd(), name)
    if vim.fn.isdirectory(path) == 1 then
      return path
    end
  end
end

---Returns the activated virtualenv (`$VIRTUAL_ENV`) or the local one.
---@return string?
function M.get_venv_or_local_venv_dir()
  return os.getenv("VIRTUAL_ENV") or M.get_local_venv_dir()
end

---Returns the Python interpreter of the active/local venv, falling back to
---the first `python3`/`python` on $PATH.
---@return string
function M.venv_python()
  local venv_path = M.get_venv_or_local_venv_dir()
  if venv_path then
    for _, python_bin in ipairs({ "Scripts/python.exe", "bin/python" }) do
      local candidate = vim.fs.joinpath(venv_path, python_bin)
      if vim.uv.fs_stat(candidate) then
        return candidate
      end
    end
  end
  for _, exe in ipairs({ "python3", "python" }) do
    local path = vim.fn.exepath(exe)
    if path ~= "" then
      return path
    end
  end
  return "python"
end

return M
