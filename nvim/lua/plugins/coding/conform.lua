-- Formatting
vim.pack.add({
    "https://github.com/stevearc/conform.nvim",
})

local biome = { "biome-check" }
local ruff = { "ruff_fix", "ruff_organize_imports", "ruff_format" }
local shfmt = { "shfmt" }
local stylua = { "stylua" }

require("conform").setup({
    -- Formatters for each file type
    formatters_by_ft = {
        lua = stylua,
        html = biome,
        css = biome,
        javascript = biome,
        typescript = biome,
        javascriptreact = biome,
        typescriptreact = biome,
        json = biome,
        jsonc = biome,
        python = ruff,
        sh = shfmt,
        bash = shfmt,
    },

    formatters = {
        shfmt = {
            prepend_args = { "--apply-ignore" },
        },
    },

    -- Use LSP formatting when no formatter is available
    default_format_opts = {
        lsp_format = "fallback",
    },

    format_on_save = {
        timeout_ms = 1000,
    },
})

local nmap = require("config.utils").nmap
nmap("<leader>f", function()
    require("conform").format({ async = true })
end, "Format file")
