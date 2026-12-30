-- Buffer deletion
vim.pack.add({
    "https://github.com/nvim-mini/mini.bufremove",
})

require("mini.bufremove").setup()

local nmap = require("config.utils").nmap
nmap("<leader>x", function()
    MiniBufremove.delete()
end, "Delete buffer")
nmap("<leader>X", function()
    for _, bufnr in ipairs(vim.api.nvim_list_bufs()) do
        if vim.bo[bufnr].buflisted then
            MiniBufremove.delete(bufnr)
        end
    end
end, "Delete all buffers")
