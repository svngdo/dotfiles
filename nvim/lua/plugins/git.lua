-- Git
vim.pack.add({
    -- Change markers in the gutter
    "https://github.com/lewis6991/gitsigns.nvim",

    -- Lazygit popup
    "https://github.com/kdheepak/lazygit.nvim",
})

local utils = require("config.utils")
local map, nmap = utils.map, utils.nmap

require("gitsigns").setup({
    current_line_blame = true,
    current_line_blame_opts = {
        virt_text = true,
        virt_text_pos = "eol",
        delay = 300,
        ignore_whitespace = true,
    },
    current_line_blame_formatter = "<author>, <author_time:%R> - <summary>",

    on_attach = function(bufnr)
        local gs = require("gitsigns")
        local opts = { buffer = bufnr }

        -- Jump between changes
        nmap("]h", function()
            gs.nav_hunk("next")
        end, "Next hunk", opts)
        nmap("[h", function()
            gs.nav_hunk("prev")
        end, "Previous hunk", opts)

        -- Act on a change
        nmap("<leader>gp", gs.preview_hunk, "Preview hunk", opts)
        nmap("<leader>gs", gs.stage_hunk, "Stage/unstage hunk", opts)
        nmap("<leader>gr", gs.reset_hunk, "Reset hunk", opts)

        -- Act on selected lines only
        map("x", "<leader>gs", function()
            gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Stage selection", opts)
        map("x", "<leader>gr", function()
            gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
        end, "Reset selection", opts)

        -- Full commit message for this line
        nmap("<leader>gb", function()
            gs.blame_line({ full = true })
        end, "Blame line", opts)
    end,
})

-- Open lazygit full screen
vim.g.lazygit_floating_window_scaling_factor = 1

nmap("<leader>gg", "<cmd>LazyGit<cr>", "Lazygit")
