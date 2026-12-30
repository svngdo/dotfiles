-- Bufferline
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

local nmap = require("config.utils").nmap

-- Navigate buffers
nmap("<S-h>", "<cmd>BufferLineCyclePrev<cr>", "Previous buffer")
nmap("<S-l>", "<cmd>BufferLineCycleNext<cr>", "Next buffer")

-- Move buffers
nmap("<leader>bh", "<cmd>BufferLineMovePrev<cr>", "Move buffer left")
nmap("<leader>bl", "<cmd>BufferLineMoveNext<cr>", "Move buffer right")

-- Pin buffer
nmap("<leader>bp", "<cmd>BufferLineTogglePin<cr>", "Toggle buffer pin")
