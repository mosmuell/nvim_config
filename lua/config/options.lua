vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Remote-plugin providers that are never used (and not installed)
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0

if vim.fn.has("win32") == 1 then
  -- PowerShell as 'shell', as recommended by `:help shell-powershell`
  local pwsh = vim.fn.executable("pwsh") == 1
  vim.opt.shell = pwsh and "pwsh" or "powershell"
  vim.opt.shellcmdflag = "-NoLogo -NoProfile -ExecutionPolicy RemoteSigned -Command "
    .. "[Console]::InputEncoding=[Console]::OutputEncoding=[System.Text.UTF8Encoding]::new();"
    .. "$PSDefaultParameterValues['Out-File:Encoding']='utf8';"
    .. (pwsh and "$PSStyle.OutputRendering='PlainText';" or "")
  vim.opt.shellpipe = "> %s 2>&1"
  vim.opt.shellquote = ""
  vim.opt.shellxquote = ""
  vim.opt.shelltemp = false
  if pwsh then
    vim.env.__SuppressAnsiEscapeSequences = 1
  end
else
  vim.opt.shell = "sh"
end

vim.opt.number = true         -- set numbered lines
vim.opt.relativenumber = true -- Show the line number relative to the line with the cursor in front of each line

vim.opt.tabstop = 4           -- insert 4 spaces for a tab
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4        -- the number of spaces inserted for each indentation
vim.opt.expandtab = true      -- convert tabs to spaces

vim.opt.clipboard = "unnamedplus"                       -- allows neovim to access the system clipboard
vim.opt.completeopt = { "menu", "menuone", "noselect" } -- mostly just for cmp
vim.opt.ignorecase = true                               -- ignore case in search patterns
vim.opt.smartcase = true                                -- ...unless the pattern contains uppercase
vim.opt.mouse = "a"                                     -- allow the mouse to be used in neovim
vim.opt.pumheight = 10                                  -- pop up menu height
vim.opt.showmode = false                                -- we don't need to see things like -- INSERT -- anymore
vim.opt.showtabline = 0                                 -- never show the tabline
vim.opt.smartindent = true                              -- make indenting smarter again
vim.opt.splitbelow = true                               -- force all horizontal splits to go below current window
vim.opt.splitright = true                               -- force all vertical splits to go to the right of current window
vim.opt.timeoutlen = 300                                -- time to wait for a mapped sequence to complete (in milliseconds)

vim.opt.swapfile = false
vim.opt.writebackup = false
vim.opt.undofile = true             -- enable persistent undo
vim.opt.undodir = "~/.vim/undodir" -- `~` is expanded by Neovim (0.13+)

vim.opt.updatetime = 300                        -- faster CursorHold (4000ms default)
vim.opt.cursorline = true                       -- highlight the current line
vim.opt.laststatus = 3                          -- a single global statusline
vim.opt.showcmd = false                         -- hide (partial) command in the last line of the screen
vim.opt.ruler = false                           -- hide the line and column number of the cursor position
vim.opt.signcolumn = "yes"                      -- always show the sign column, otherwise it would shift the text each time
vim.opt.wrap = false                            -- display lines as one long line
vim.opt.linebreak = true                        -- when wrapping, break at word boundaries
vim.opt.scrolloff = 8                           -- minimal number of screen lines to keep above and below the cursor
vim.opt.sidescrolloff = 8                       -- minimal number of screen columns to keep to the left and right of the cursor if wrap is `false`
vim.opt.fillchars:append({ eob = " " })         -- show empty lines at the end of a buffer as ` ` {default `~`}
vim.opt.shortmess:append("c")                   -- hide all the completion messages, e.g. "-- XXX completion (YYY)", "match 1 of 2", "The only match", "Pattern not found"
vim.opt.whichwrap:append("<,>,[,],h,l")         -- keys allowed to move to the previous/next line when the beginning/end of line is reached
vim.opt.iskeyword:append("-")                   -- treats words with `-` as single words
vim.opt.formatoptions:remove({ "c", "r", "o" }) -- NOTE: no effect in practice, filetype plugins reset 'formatoptions'
vim.opt.colorcolumn = "88"

vim.opt.list = true
vim.opt.listchars:append({ space = "⋅", eol = "↴" })

-- Folding is set up per buffer by treesitter (see plugins/treesitter.lua);
-- keep everything unfolded when a file is opened.
vim.opt.foldenable = false
