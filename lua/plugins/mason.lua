require("mason").setup({
  PATH = "append", -- prefer tools already on $PATH (e.g. from a venv) over Mason's
  ui = {
    icons = {
      package_installed = "◍",
      package_pending = "◍",
      package_uninstalled = "◍",
    },
  },
})
