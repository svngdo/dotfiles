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

local nmap = require("config.utils").nmap
nmap("<leader>p", fzf.files, "Find files")
nmap("<leader>/", fzf.live_grep, "Live grep")
nmap("<leader>,", fzf.buffers, "Buffers")
nmap("<leader>d", fzf.diagnostics_document, "Buffer diagnostics")
nmap("<leader>D", fzf.diagnostics_workspace, "Workspace diagnostics")
