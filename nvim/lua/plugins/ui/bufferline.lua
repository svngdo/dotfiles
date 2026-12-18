-- Buffer line
vim.pack.add({
    "https://github.com/akinsho/bufferline.nvim",
})

local function delete_buffer(bufnr)
    require("mini.bufremove").delete(bufnr)
end

require("bufferline").setup({
    options = {
        indicator = { style = "none" },
        always_show_bufferline = true,
        show_buffer_close_icons = false,

        -- Close with the mouse without breaking the layout
        close_command = delete_buffer,
        right_mouse_command = delete_buffer,

        -- Leave space above the file tree
        offsets = {
            {
                filetype = "NvimTree",
                text = "",
                separator = true,
                text_align = "left",
            },
        },
    },
})

-- Navigate buffers
vim.keymap.set("n", "<S-h>", "<cmd>BufferLineCyclePrev<cr>", { desc = "Previous buffer" })
vim.keymap.set("n", "<S-l>", "<cmd>BufferLineCycleNext<cr>", { desc = "Next buffer" })

-- Move buffers
vim.keymap.set("n", "<leader>bh", "<cmd>BufferLineMovePrev<cr>", { desc = "Move buffer left" })
vim.keymap.set("n", "<leader>bl", "<cmd>BufferLineMoveNext<cr>", { desc = "Move buffer right" })

-- Pin buffer
vim.keymap.set("n", "<leader>bp", "<cmd>BufferLineTogglePin<cr>", { desc = "Pin buffer" })
