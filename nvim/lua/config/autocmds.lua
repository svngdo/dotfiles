local augroup = require("config.utils").augroup

-- Highlight yanked text
vim.api.nvim_create_autocmd("TextYankPost", {
    group = augroup("highlight_yank"),
    callback = function()
        vim.hl.hl_op()
    end,
})

-- Enable word wrapping for Markdown and text files
vim.api.nvim_create_autocmd("FileType", {
    group = augroup("wrap_text"),
    pattern = { "markdown", "text" },
    callback = function()
        vim.opt_local.wrap = true
        vim.opt_local.linebreak = true
    end,
})

local function is_real_file(buf)
    return vim.bo[buf].buftype == "" and vim.api.nvim_buf_get_name(buf) ~= ""
end

local view_group = augroup("remember_view")

-- Save view when leaving a window
vim.api.nvim_create_autocmd("BufWinLeave", {
    group = view_group,
    callback = function(args)
        if is_real_file(args.buf) then
            vim.cmd("silent! mkview")
        end
    end,
})

-- Restore view when entering a window
vim.api.nvim_create_autocmd("BufWinEnter", {
    group = view_group,
    callback = function(args)
        if is_real_file(args.buf) then
            vim.cmd("silent! loadview")
        end
    end,
})
