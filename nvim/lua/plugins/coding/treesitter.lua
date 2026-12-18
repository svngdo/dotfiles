-- Syntax parsing and highlighting
vim.pack.add({
    "https://github.com/nvim-treesitter/nvim-treesitter",
})

local parsers = {
    "bash",
    "css",
    "diff",
    "fish",
    "go",
    "gomod",
    "gosum",
    "gowork",
    "graphql",
    "html",
    "javascript",
    "jsdoc",
    "json",
    "json5",
    "lua",
    "luadoc",
    "luap",
    "markdown",
    "markdown_inline",
    "python",
    "query",
    "toml",
    "tsx",
    "typescript",
    "vim",
    "vimdoc",
    "yaml",
}

-- Install missing parsers in the background
require("nvim-treesitter").install(parsers)

vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("UserTreesitter", {}),
    callback = function(ev)
        local lang = vim.treesitter.language.get_lang(ev.match)

        -- Skip languages that aren't listed or installed yet
        if not lang or not vim.list_contains(parsers, lang) then
            return
        end
        if not vim.treesitter.language.add(lang) then
            return
        end

        -- Highlighting
        vim.treesitter.start(ev.buf, lang)

        -- Folding, with all folds open by default
        if vim.treesitter.query.get(lang, "folds") then
            vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
            vim.wo[0][0].foldmethod = "expr"
            vim.wo[0][0].foldlevel = 99
        end

        -- Indentation (experimental)
        if vim.treesitter.query.get(lang, "indents") then
            vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end
    end,
})
