-- Fuzzy finder
vim.pack.add({
    "https://github.com/ibhagwan/fzf-lua",
})

local fzf = require("fzf-lua")

fzf.setup({
    files = {
        -- Include hidden and ignored files, but skip bulky folders
        fd_opts = table.concat({
            "--color=never",
            "--type f",
            "--type l",
            "--follow",
            "--hidden",
            "--no-ignore",
            "--exclude .git",
            "--exclude node_modules",
            "--exclude .venv",
            "--exclude venv",
        }, " "),
    },
    grep = {
        hidden = true, -- search dotfiles too
        follow = true,
        rg_opts = table.concat({
            "--column",
            "--line-number",
            "--no-heading",
            "--color=always",
            "--smart-case",
            "--max-columns=4096",
            "--glob '!.git'",
            "--glob '!**/*-lock.json'",
            "--glob '!*.lock'",
            "-e", -- must stay last
        }, " "),
    },
    -- Catppuccin Latte
    fzf_colors = {
        true,
        ["fg+"] = { "fg", "Normal" },
        ["bg+"] = { "bg", "Visual" },
        ["hl"] = { "fg", "Function" },
        ["hl+"] = { "fg", "DiagnosticError" },
        ["gutter"] = { "bg", "FzfLuaNormal" },
        ["pointer"] = { "fg", "DiagnosticError" },
        ["info"] = { "fg", "Comment" },
        ["separator"] = { "fg", "FzfLuaBorder" },
    } --[[@as any]],
})

vim.keymap.set("n", "<leader>p", fzf.files, { desc = "Find files" })
vim.keymap.set("n", "<leader>/", fzf.live_grep, { desc = "Live grep" })
vim.keymap.set("n", "<leader>,", fzf.buffers, { desc = "Buffers" })
vim.keymap.set("n", "<leader>d", fzf.diagnostics_document, { desc = "Buffer diagnostics" })
vim.keymap.set("n", "<leader>D", fzf.diagnostics_workspace, { desc = "Workspace diagnostics" })

-- LSP pickers
vim.api.nvim_create_autocmd("LspAttach", {
    group = vim.api.nvim_create_augroup("UserFzfLsp", {}),
    callback = function(ev)
        local function map(lhs, rhs, desc, opts)
            opts = vim.tbl_extend("force", { buffer = ev.buf, desc = desc }, opts or {})
            vim.keymap.set("n", lhs, rhs, opts)
        end

        map("gd", fzf.lsp_definitions, "Go to definition")
        map("gD", fzf.lsp_declarations, "Go to declaration")
        map("gy", fzf.lsp_typedefs, "Go to type definition")
        map("gr", fzf.lsp_references, "Find references", { nowait = true })
        map("gi", fzf.lsp_implementations, "Go to implementation")
        map("gO", fzf.lsp_document_symbols, "Document symbols")
    end,
})
