-- Git
vim.pack.add({
    -- Change markers in the gutter
    "https://github.com/lewis6991/gitsigns.nvim",

    -- Lazygit popup
    "https://github.com/kdheepak/lazygit.nvim",
})

require("gitsigns").setup({
    current_line_blame = true,
    current_line_blame_opts = {
        virt_text = true,
        virt_text_pos = "eol",
        delay = 300,
        ignore_whitespace = true,
    },
    current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",
})

vim.keymap.set("n", "<leader>gb", "<cmd>Gitsigns toggle_current_line_blame<cr>", { desc = "Toggle git blame" })

-- Open lazygit full screen
vim.g.lazygit_floating_window_scaling_factor = 1

vim.keymap.set("n", "<leader>gg", "<cmd>LazyGit<cr>", { desc = "Lazygit" })
