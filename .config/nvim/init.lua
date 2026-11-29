-- Leader
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Editor
vim.o.number = true
vim.o.relativenumber = true
vim.o.cursorline = true
vim.o.mouse = ""
vim.o.clipboard = "unnamedplus"
vim.o.wrap = false
vim.o.scrolloff = 10
vim.o.sidescrolloff = 8
vim.o.signcolumn = "yes"
vim.o.winborder = "rounded"
vim.o.laststatus = 3
vim.o.undofile = true
vim.o.splitbelow = true
vim.o.splitright = true

-- Colorscheme
vim.o.background = "dark"
vim.cmd.colorscheme("habamax")

-- Search
vim.o.ignorecase = true
vim.o.smartcase = true
vim.opt.path:append("**")

-- Completion
vim.o.autocomplete = true
vim.o.completeopt = "menu,menuone,noselect"
vim.opt.complete:append("o")

-- Diagnostics
vim.diagnostic.config({
    virtual_text = true,
})

-- Keymaps
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>")
vim.keymap.set("n", "gd", vim.lsp.buf.definition)


require("init")
