-- Icons (load before plugins that use them)
vim.pack.add({
    "https://github.com/nvim-mini/mini.icons",
})

require("mini.icons").setup()

-- Stand in for nvim-web-devicons
MiniIcons.mock_nvim_web_devicons()
