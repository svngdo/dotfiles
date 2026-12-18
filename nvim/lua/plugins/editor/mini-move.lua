-- Move lines and selections
vim.pack.add({
    "https://github.com/nvim-mini/mini.move",
})

require("mini.move").setup({
    -- Up/down only (Alt+j / Alt+k)
    mappings = {
        left = "",
        right = "",
        line_left = "",
        line_right = "",
    },
})
