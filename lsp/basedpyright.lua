return {
  root_markers = { "pyproject.toml", "setup.py", "setup.cfg", "requirements.txt", "Pipfile", ".git" },
  settings = {
    -- basedpyright reads `basedpyright.*`, not pyright's `pyright.*` /
    -- `python.analysis.*` keys (only `python.pythonPath` is shared).
    basedpyright = {
      -- Using Ruff's import organizer
      disableOrganizeImports = true,
      analysis = {
        typeCheckingMode = "standard",
        inlayHints = {
          variableTypes       = true,
          callArgumentNames   = true,
          functionReturnTypes = true,
          genericTypes        = true,
        },
      },
    },
    python = {
      pythonPath = require("utils.paths").venv_python(),
    },
  },
}
