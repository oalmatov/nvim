-- set leader
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- options
vim.opt.wrap = false
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.incsearch = true
vim.opt.hlsearch = true
vim.opt.expandtab = true
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.smartcase = true
vim.opt.smartindent = true
vim.opt.clipboard = "unnamedplus"
vim.swapfile = false
vim.opt.winborder = "rounded"
vim.opt.signcolumn = "yes"
vim.opt.textwidth = 120

vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })
