-- Plugins (vim.pack)
vim.api.nvim_create_user_command("PackUpdate", function(opts)
    local names = #opts.fargs > 0 and opts.fargs or nil
    vim.pack.update(names)
end, {
    nargs = "*",
    complete = function()
        return vim.iter(vim.pack.get())
            :map(function(plugin)
                return plugin.spec.name
            end)
            :totable()
    end,
    desc = "Update plugins (all, or the ones named)",
})

vim.api.nvim_create_user_command("PackStatus", function()
    vim.pack.update(nil, { offline = true })
end, { desc = "Show plugin status without network" })

vim.api.nvim_create_user_command("PackClean", function()
    local unused = vim.iter(vim.pack.get())
        :filter(function(plugin)
            return not plugin.active
        end)
        :map(function(plugin)
            return plugin.spec.name
        end)
        :totable()

    if #unused == 0 then
        vim.notify("No unused plugins")
        return
    end

    if vim.fn.confirm("Remove: " .. table.concat(unused, ", ") .. "?", "&Yes\n&No", 2) == 1 then
        vim.pack.del(unused)
        vim.notify("Removed: " .. table.concat(unused, ", "))
    end
end, { desc = "Remove plugins no longer in your config" })

vim.api.nvim_create_user_command("UndoClean", function()
    local dir = vim.fn.stdpath("state") .. "/undo"
    local limit = os.time() - 30 * 24 * 60 * 60 -- 30 days
    local count = 0
    for name, type in vim.fs.dir(dir) do
        local path = dir .. "/" .. name
        local stat = vim.uv.fs_stat(path)
        if type == "file" and stat and stat.mtime.sec < limit then
            vim.uv.fs_unlink(path)
            count = count + 1
        end
    end
    vim.notify("Removed " .. count .. " undo files")
end, {})
