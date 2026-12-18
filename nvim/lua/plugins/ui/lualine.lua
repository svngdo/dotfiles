-- Statusline
vim.pack.add({
    "https://github.com/nvim-lualine/lualine.nvim",
})

require("lualine").setup({
    options = {
        globalstatus = true, -- one statusline for all splits
        section_separators = "",
        component_separators = "",
    },
    sections = {
        lualine_a = { "mode" },
        lualine_b = { "branch" },
        lualine_c = {
            {
                "filename",
                path = 1, -- relative to the current working directory
            },
        },
        lualine_x = { "diagnostics", "diff" },
        lualine_y = { "filetype" },
        lualine_z = { "location" },
    },
})
