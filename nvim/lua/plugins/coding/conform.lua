-- Formatting
vim.pack.add({
    "https://github.com/stevearc/conform.nvim",
})

-- Biome formatter, lint fixes and import sorting
local biome = { "biome-check" }
local biome_markers = { "biome.json", "biome.jsonc" }

require("conform").setup({
    -- Formatters for each file type
    formatters_by_ft = {
        lua = { "stylua" },
        html = biome,
        css = biome,
        javascript = biome,
        typescript = biome,
        javascriptreact = biome,
        typescriptreact = biome,
        json = biome,
        jsonc = biome,
        python = { "ruff_fix", "ruff_format" },
    },

    formatters = {
        ["biome-check"] = {
            append_args = function(_, ctx)
                -- Use the project's Biome ocnfig if it has one
                if vim.fs.root(ctx.dirname, biome_markers) then
                    return {}
                end
                -- Otherwise use the global config
                return { "--config-path", vim.fn.expand("~/.config/biome") }
            end,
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

vim.keymap.set("n", "<leader>fm", function()
    require("conform").format({ async = true })
end, { desc = "Format file" })
