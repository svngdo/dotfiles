local o = vim.o
local opt = vim.opt

-- UI
o.termguicolors = true -- enable 24-bit RGB colors
o.number = true
o.numberwidth = 1 -- minimum width of the number column (default 4)
o.signcolumn = "yes" -- always show, so text doesn't shift
o.cursorline = true
o.winborder = "rounded"

-- Invisible characters
o.list = true
opt.listchars = {
    tab = "» ", -- tabs
    lead = "·", -- leading spaces
    trail = "·", -- trailing spaces
}

-- Scrolling and wrapping
o.wrap = false
o.scrolloff = 8
o.sidescrolloff = 8

-- Indent
o.expandtab = true -- pressing Tab inserts spaces
o.tabstop = 2 -- a tab looks like 2 spaces
o.shiftwidth = 2 -- indent by 2 spaces
o.smartindent = true

-- Search
o.ignorecase = true
o.smartcase = true -- case-sensitive if the search has capitals

-- Input
o.mouse = "a" -- enable the mouse in all modes
o.mousescroll = "ver:1,hor:1" -- scroll 1 line or column per tick
o.clipboard = "unnamedplus" -- use the system clipboard

-- Timing
o.updatetime = 250 -- delay before CursorHold and swap writes
o.timeoutlen = 500 -- wait for the next key in a mapping

-- Files
o.autoread = true -- reload files changed outside Neovim
o.undofile = true -- keep undo history between sessions
o.swapfile = false -- no crash recovery
o.backup = false

-- Saved views (used by mkview and loadview)
opt.viewoptions = {
    "cursor", -- cursor position
    "folds", -- manual folds and fold states
}
