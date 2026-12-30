local utils = require("config.utils")
local map, nmap = utils.map, utils.nmap

-- Window navigation
nmap("<C-h>", "<C-w>h", "Go to left window")
nmap("<C-j>", "<C-w>j", "Go to lower window")
nmap("<C-k>", "<C-w>k", "Go to upper window")
nmap("<C-l>", "<C-w>l", "Go to right window")

-- Split windows
nmap("<leader>|", "<cmd>vsplit<cr>", "Split window right")
nmap("<leader>-", "<cmd>split<cr>", "Split window below")
nmap("<leader>q", "<cmd>close<cr>", "Close window")

-- Resize windows
nmap("<C-M-h>", "<cmd>vertical resize -2<cr>", "Decrease window width")
nmap("<C-M-j>", "<cmd>resize -2<cr>", "Decrease window height")
nmap("<C-M-k>", "<cmd>resize +2<cr>", "Increase window height")
nmap("<C-M-l>", "<cmd>vertical resize +2<cr>", "Increase window width")

-- Paste
map("x", "p", "P", "Paste without yanking")

-- Centered navigation
nmap("<C-d>", "<C-d>zz", "Scroll down and center")
nmap("<C-u>", "<C-u>zz", "Scroll up and center")
nmap("n", "nzzzv", "Next search result and center")
nmap("N", "Nzzzv", "Previous search result and center")

-- Multicursor
nmap("<C-;>", function()
    local ns = vim.api.nvim_create_namespace("nvim.multicursor")
    vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
    vim.cmd("nohlsearch")
end, "Clear multicursors")

-- Utilities
nmap(";", ":", "Enter command mode", { silent = false })
nmap("<Esc>", "<cmd>nohlsearch<cr>", "Clear search")
nmap("<C-s>", "<cmd>w<cr>", "Save file")
nmap("<C-a>", "ggVG", "Select all")

-- Diagnostics
nmap("gl", vim.diagnostic.open_float, "Show diagnostic")
