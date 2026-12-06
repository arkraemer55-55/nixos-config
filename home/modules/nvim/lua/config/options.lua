local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation (4 spaces standard for Rust & Python)
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- Search
opt.termguicolors = true
opt.signcolumn = "yes"
opt.cursorline = true
opt.scrolloff = 8
opt.wrap = false

-- Splits & Clipboard
opt.splitright = true
opt.splitbelow = true
opt.clipboard = "unnamedplus"

-- Persistence & Responsiveness
opt.undofile = true
opt.updatetime = 250

-- Rust analyzer persistence
vim.diagnostic.config({ virtual_text = true, signs = true })
