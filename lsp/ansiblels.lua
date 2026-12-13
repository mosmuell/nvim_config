-- Merged on top of nvim-lspconfig's ansiblels defaults.
return {
  settings = {
    ansible = {
      ansible = {
        useFullyQualifiedCollectionNames = true,
      },
      ansibleLint = {
        enabled = true,
        path = "ansible-lint",
      },
      completion = {
        provideRedirectModules = true,
        provideModuleOptionAliases = true,
      },
    },
  },
}
