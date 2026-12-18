-- File explorer
vim.pack.add({
    "https://github.com/nvim-tree/nvim-tree.lua",
})

require("nvim-tree").setup({
    disable_netrw = true,
    sync_root_with_cwd = true, -- follow :cd
    hijack_cursor = true, -- keep cursor on the file name

    trash = {
        cmd = "trash",
    },

    actions = {
        change_dir = {
            enable = true,
            global = true, -- Ctrl+] / - use :cd, so fzf-lua follows
        },
    },

    view = {
        width = 35,
        preserve_window_proportions = true,
    },

    -- Highlight the current file in the tree
    update_focused_file = {
        enable = true,
    },

    -- Show dotfiles and ignored files
    filters = {
        dotfiles = false,
        git_ignored = false,
        custom = { "__pycache__" },
    },

    renderer = {
        highlight_opened_files = "all",
        indent_markers = {
            enable = true,
        },
        icons = {
            show = {
                git = false,
                modified = false,
                folder_arrow = false,
            },
        },
    },

    on_attach = function(bufnr)
        local api = require("nvim-tree.api")

        -- Keep the default keymaps, then override d and D
        api.map.on_attach.default(bufnr)

        vim.keymap.set("n", "d", api.fs.trash, { buffer = bufnr, desc = "Trash" })
        vim.keymap.set("n", "D", api.fs.remove, { buffer = bufnr, desc = "Delete permanently" })
    end,
})

vim.keymap.set("n", "<leader>e", "<cmd>NvimTreeToggle<cr>", { desc = "Toggle file tree" })
