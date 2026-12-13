-- Give every server the completion capabilities nvim-cmp advertises.
local capabilities = require("cmp_nvim_lsp").default_capabilities()
vim.lsp.config("*", { capabilities = capabilities })

vim.diagnostic.config({
  virtual_text = true,
  signs = {
    text = {
      [vim.diagnostic.severity.ERROR] = "",
      [vim.diagnostic.severity.WARN] = "",
      [vim.diagnostic.severity.INFO] = "",
      [vim.diagnostic.severity.HINT] = "",
    },
  },
  severity_sort = true,
  float = { border = "rounded", source = true },
})

-- Every `lsp/<name>.lua` file is a `vim.lsp.Config` for server `<name>`
-- (see `:help lsp-config`). Enable all of them; install the matching tool
-- with `:Mason` before opening a file of that type.
-- Defaults (cmd, filetypes, root_markers) come from nvim-lspconfig's own
-- `lsp/` files; ours only add overrides on top.
local servers = {}
for name in vim.fs.dir(vim.fn.stdpath("config") .. "/lsp") do
  table.insert(servers, (name:gsub("%.lua$", "")))
end
vim.lsp.enable(servers)
