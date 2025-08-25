-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = " " 

-- regular options
local opt = vim.opt

opt.number = true
opt.relativenumber = true
opt.autoread = true
opt.expandtab = true
opt.shiftwidth = 4
opt.tabstop = 4
opt.smartindent = true
opt.wrap = false
opt.swapfile = false
opt.backup = false
opt.undofile = true
opt.hlsearch = false
opt.incsearch = true
opt.termguicolors = true
opt.scrolloff = 8
opt.signcolumn = "yes"
opt.updatetime = 50
opt.clipboard = "unnamedplus"  -- Use system clipboard
opt.mouse = "a"  -- Enable mouse support
