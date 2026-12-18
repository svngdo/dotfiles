-- Completion
vim.pack.add({
    -- Fuzzy matching library for Blink
    "https://github.com/saghen/blink.lib",

    -- Autocompletion engine
    "https://github.com/saghen/blink.cmp",
})

-- Blink
local cmp = require("blink.cmp")

-- Build the Rust fuzzy matcher and wait for it to finish
cmp.build():pwait()

cmp.setup({
    keymap = { preset = "super-tab" },

    completion = { documentation = { auto_show = false } },

    sources = { default = { "lsp", "path", "snippets", "buffer" } },

    signature = {
        enabled = true,
        window = {
            show_documentation = false,
        },
    },

    fuzzy = { implementation = "rust" },
})
