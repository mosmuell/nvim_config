local actions = require("telescope.actions")

local M = {}

require("telescope").setup({
  defaults = {
    prompt_prefix = "\u{f002} ", -- nf-fa-search
    -- Must be as wide as `entry_prefix` ("  "): telescope identifies the old
    -- prefix by comparing text, and a shorter caret makes lines drift right.
    selection_caret = "  ",
    path_display = { "smart" },
    file_ignore_patterns = { "%.git/", "node_modules" },
    mappings = {
      i = {
        ["<Down>"] = actions.move_selection_next,
        ["<Up>"] = actions.move_selection_previous,
        ["<C-j>"] = actions.move_selection_next,
        ["<C-k>"] = actions.move_selection_previous,
        ["<C-u>"] = false, -- clear the prompt rather than scroll the previewer
      },
    },
  },
  pickers = {
    git_files = {
      show_untracked = true, -- shows untracked files
    },
  },
})

-- Falls back to find_files if git_files can't find a .git directory.
-- https://github.com/nvim-telescope/telescope.nvim/wiki/Configuration-Recipes#falling-back-to-find_files-if-git_files-cant-find-a-git-directory
-- `git rev-parse` is cached per cwd since process creation is expensive on Windows.
local is_inside_work_tree = {}

function M.project_files(opts)
  local builtin = require("telescope.builtin")
  opts = opts or {}

  local cwd = vim.fn.getcwd()
  if is_inside_work_tree[cwd] == nil then
    vim.fn.system("git rev-parse --is-inside-work-tree")
    is_inside_work_tree[cwd] = vim.v.shell_error == 0
  end

  if is_inside_work_tree[cwd] then
    builtin.git_files(opts)
  else
    builtin.find_files(opts)
  end
end

return M
