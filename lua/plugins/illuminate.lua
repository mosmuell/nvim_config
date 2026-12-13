require("illuminate").configure({
  -- Replaces the default list, so its entries (dirbuf, dirvish, fugitive) are repeated
  filetypes_denylist = {
    "dirbuf",
    "dirvish",
    "fugitive",
    "toggleterm",
    "TelescopePrompt",
    "NvimTree",
  },
})
