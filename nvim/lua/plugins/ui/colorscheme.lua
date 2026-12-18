-- Colorscheme
vim.pack.add({
    { src = "https://github.com/catppuccin/nvim", name = "catppuccin" },
})

require("catppuccin").setup({
    flavour = "auto", -- follow vim.o.background
    background = { light = "latte", dark = "mocha" },
})

vim.cmd.colorscheme("catppuccin-nvim")
