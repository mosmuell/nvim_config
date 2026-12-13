---@type vim.lsp.Config
return {
  settings = {
    Lua = {
      format = {
        defaultConfig = {
          quote_style = "double",
        },
      },
      telemetry = {
        enable = false,
      },
      hint = { enable = true },
    },
  },
}
