vim.pack.add({
    -- LSP/tool installer
    "https://github.com/mason-org/mason.nvim",

    -- Mason <-> LSP integration
    "https://github.com/mason-org/mason-lspconfig.nvim",

    -- Installer formatters/LSPs/linters/etc.
    "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim",

    -- LSP configurations
    "https://github.com/neovim/nvim-lspconfig",

    -- Better Lua/Neovim development environment
    "https://github.com/folke/lazydev.nvim",
})

require("lazydev").setup()
require("mason").setup()
require("mason-lspconfig").setup() -- enables installed serveres automatically
require("mason-tool-installer").setup({
    ensure_installed = {
        "html",
        "cssls",
        "ts_ls",
        "tailwindcss",
        "ty",
        "ruff",
        "lua_ls",
        "jsonls",
        "yamlls",
        "dockerls",
        "bashls",
        "sqls",
        "stylua",
    },
})

-- LSP
vim.lsp.enable("biome")

local augroup = require("config.utils").augroup
local attach_group = augroup("lsp_attach")
local highlight_group = augroup("lsp_highlight")

vim.api.nvim_create_autocmd("LspAttach", {
    group = attach_group,
    callback = function(ev)
        local buf = ev.buf

        local client = vim.lsp.get_client_by_id(ev.data.client_id)
        if not client then
            return
        end
        -- ty handles hover, so turn off Ruff's
        if client and client.name == "ruff" then
            client.server_capabilities.hoverProvider = false
        end

        local fzf = require("fzf-lua")
        local nmap = require("config.utils").nmap
        local opts = { buffer = buf }

        nmap("gd", fzf.lsp_definitions, "Go to definition", opts)
        nmap("gD", fzf.lsp_declarations, "Go to declaration", opts)
        nmap("grr", fzf.lsp_references, "Find references", opts)
        nmap("gri", fzf.lsp_implementations, "Go to implementation", opts)
        nmap("grt", fzf.lsp_typedefs, "Go to type definition", opts)
        nmap("gO", fzf.lsp_document_symbols, "Document symbols", opts)

        if client:supports_method("textDocument/documentHighlight") then
            -- Clear buffer's old rules before adding new ones
            vim.api.nvim_clear_autocmds({ group = highlight_group, buffer = buf })

            vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI" }, {
                group = highlight_group,
                buffer = buf,
                callback = vim.lsp.buf.document_highlight,
            })
            vim.api.nvim_create_autocmd("CursorMoved", {
                group = highlight_group,
                buffer = buf,
                callback = vim.lsp.buf.clear_references,
            })
        end
    end,
})

vim.diagnostic.config({
    virtual_text = true,
    underline = true,
    signs = {
        text = {
            [vim.diagnostic.severity.ERROR] = "󰅚 ",
            [vim.diagnostic.severity.WARN] = "󰀪 ",
            [vim.diagnostic.severity.INFO] = "󰋽 ",
            [vim.diagnostic.severity.HINT] = "󰌶 ",
        },
    },
})
