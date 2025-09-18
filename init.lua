require("dannyharris.remap")
require("statusline")

local builtin = require('telescope.builtin')
vim.keymap.set('n', '<leader>pf', builtin.find_files, {})
vim.keymap.set('n', '<C-p', builtin.git_files, {})

vim.g.netrw_bufsettings = 'noma nomod nu rnu nobl nowrap ro'

vim.opt.number = true
vim.opt.relativenumber = true
