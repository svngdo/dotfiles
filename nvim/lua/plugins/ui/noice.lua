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
    views = {
        mini = {
            timeout = 3000, -- stay for 3 seconds
        },
    },
})

local nmap = require("config.utils").nmap

nmap("<leader>n", "<cmd>Noice all<cr>", "All messages")
