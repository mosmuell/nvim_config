-- Properly configures lua_ls for editing this Neovim config: only the
-- plugin modules actually `require`d get loaded as workspace libraries.
require("lazydev").setup({
  library = {
    -- Load luv types (bundled with lua_ls) when the `vim.uv` word is found
    { path = "${3rd}/luv/library", words = { "vim%.uv" } },
  },
})
