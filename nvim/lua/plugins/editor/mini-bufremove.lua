-- Buffer deletion
vim.pack.add({
    "https://github.com/nvim-mini/mini.bufremove",
})

require("mini.bufremove").setup()

vim.keymap.set("n", "<leader>x", function()
    MiniBufremove.delete()
end, { desc = "Delete buffer" })
