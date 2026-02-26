-- colorscheme
local shared = require("config.shared")
vim.cmd("colorscheme " .. shared.colorscheme)

-- options
vim.opt.nu = true
vim.opt.relativenumber = true

vim.opt.expandtab = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2
