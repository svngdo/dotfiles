-- Indentation guides
vim.pack.add({
    "https://github.com/lukas-reineke/indent-blankline.nvim",
})

local highlight = {
    "RainbowRed",
    "RainbowYellow",
    "RainbowBlue",
    "RainbowOrange",
    "RainbowGreen",
    "RainbowViolet",
    "RainbowCyan",
}

local hooks = require("ibl.hooks")

hooks.register(hooks.type.HIGHLIGHT_SETUP, function()
    vim.api.nvim_set_hl(0, "RainbowRed", { fg = "#E06C75" })
    vim.api.nvim_set_hl(0, "RainbowYellow", { fg = "#E5C07B" })
    vim.api.nvim_set_hl(0, "RainbowBlue", { fg = "#61AFEF" })
    vim.api.nvim_set_hl(0, "RainbowOrange", { fg = "#D19A66" })
    vim.api.nvim_set_hl(0, "RainbowGreen", { fg = "#98C379" })
    vim.api.nvim_set_hl(0, "RainbowViolet", { fg = "#C678DD" })
    vim.api.nvim_set_hl(0, "RainbowCyan", { fg = "#56B6C2" })
end)

require("ibl").setup({
    indent = { char = "│" }, -- default dim color, no rainbow
    scope = {
        highlight = highlight, -- colored by nesting depth of the current scope
        show_start = false, -- no underline at the scope's first line
        show_end = false, -- no underline at the scope's last line

        -- Treat every node type as a scope
        include = {
            node_type = { ["*"] = { "*" } },
        },
    },
})
