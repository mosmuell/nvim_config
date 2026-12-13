-- Ansible: YAML files in the usual Ansible locations get the `yaml.ansible`
-- filetype, so ansiblels attaches (and YAML ftplugin/treesitter still apply).
local ansible = "yaml.ansible"

vim.filetype.add({
  pattern = {
    [".*/roles/.*%.ya?ml"] = ansible,
    [".*/group_vars/.*%.ya?ml"] = ansible,
    [".*/group_vars/[^/.]+"] = ansible, -- e.g. group_vars/all (no extension)
    [".*/host_vars/.*%.ya?ml"] = ansible,
    [".*/host_vars/[^/.]+"] = ansible,
    [".*/inventory/.*%.ya?ml"] = ansible,
    [".*/inventories/.*%.ya?ml"] = ansible,
  },
})
