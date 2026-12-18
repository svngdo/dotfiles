-- Command-line UI
vim.pack.add({
    "https://github.com/folke/noice.nvim",
    "https://github.com/MunifTanjim/nui.nvim",
})

require("noice").setup({
    presets = {
        bottom_search = true, -- keep / search at the bottom
        command_palette = true, -- command line and completions together
        long_message_to_split = true, -- open long messages in a split
    },
})
