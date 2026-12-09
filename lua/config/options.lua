-- Leader key (must be set before lazy.nvim loads plugins)
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Format on save is OFF by default (toggle with <leader>uf).
-- Formatting whole files in other people's repos creates huge diffs,
-- like the Contributors.md PR — so it's opt-in.
vim.g.formatOnSave = false

local opt = vim.opt

-- Line numbers
opt.number = true
opt.relativenumber = true

-- Indentation (your original settings)
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true
opt.smartindent = true

-- Look
opt.termguicolors = true
opt.signcolumn = "yes" -- keeps text from shifting when signs appear
opt.cursorline = true -- highlight the current line
opt.showmode = false -- lualine already shows the mode
opt.laststatus = 3 -- one global statusline instead of one per split
opt.fillchars = { eob = " " } -- hide the ~ on empty lines
opt.wrap = false
opt.scrolloff = 8 -- keep 8 lines visible above/below the cursor
opt.sidescrolloff = 8
opt.pumheight = 12 -- max items in popup menus
opt.winborder = "rounded" -- rounded borders on floating windows (Neovim 0.11+)

-- Behaviour
opt.mouse = "a"
opt.clipboard = "unnamedplus" -- yank/paste uses the macOS clipboard
opt.undofile = true -- undo history survives closing files
opt.ignorecase = true -- case-insensitive search...
opt.smartcase = true -- ...unless you type a capital letter
opt.splitright = true
opt.splitbelow = true
opt.updatetime = 250 -- faster diagnostics / gitsigns updates
opt.timeoutlen = 400 -- which-key popup delay
opt.confirm = true -- ask to save instead of failing on :q
opt.inccommand = "split" -- live preview of :s substitutions
