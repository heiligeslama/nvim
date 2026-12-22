vim.g.mapleader = ","
vim.g.wrap = true
vim.g.linebreak = true
vim.g.nolist = true

vim.o.number = true
vim.o.termguicolors = true
vim.o.relativenumber = false
vim.o.so = 16
vim.o.smartindent = true
vim.o.tabstop = 4
vim.o.softtabstop = 4
vim.o.expandtab = true
vim.o.shiftwidth = 4
vim.o.mouse = ""
vim.o.incsearch = true
vim.o.cpoptions = "$"
vim.o.backup = false
vim.o.spell = true
vim.o.colorcolumn = "80"
vim.o.laststatus = 3
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = "yes"
vim.o.completeopt = { "menuone", "noinsert", "popup", "preview", "pathopt" }
vim.o.winborder = "rounded"

vim.filetype.add({ extension = { pl = "prolog", plt = "prolog" } })
