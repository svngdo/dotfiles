-- Plugins (vim.pack)

---@param plugins vim.pack.PlugData[]
---@return string[]
local function plugin_names(plugins)
    return vim.tbl_map(function(plugin)
        return plugin.spec.name
    end, plugins)
end

vim.api.nvim_create_user_command("PackUpdate", function(opts)
    local names = #opts.fargs > 0 and opts.fargs or nil
    vim.pack.update(names)
end, {
    nargs = "*",
    complete = function()
        return plugin_names(vim.pack.get())
    end,
    desc = "Update plugins (all, or the ones named)",
})

vim.api.nvim_create_user_command("PackStatus", function()
    vim.pack.update(nil, { offline = true })
end, { desc = "Show plugin status without network" })

vim.api.nvim_create_user_command("PackClean", function()
    local inactive = vim.tbl_filter(function(plugin)
        return not plugin.active
    end, vim.pack.get())
    local unused = plugin_names(inactive)

    if #unused == 0 then
        vim.notify("No unused plugins")
        return
    end

    local names = table.concat(unused, ", ")
    if vim.fn.confirm("Remove: " .. names .. "?", "&Yes\n&No", 2) == 1 then
        vim.pack.del(unused)
        vim.notify("Removed: " .. names)
    end
end, { desc = "Remove plugins no longer in your config" })

vim.api.nvim_create_user_command("UndoClean", function()
    local dir = vim.fn.stdpath("state") .. "/undo"
    local limit = os.time() - 30 * 24 * 60 * 60 -- 30 days
    local count = 0
    for name, ftype in vim.fs.dir(dir) do
        local path = dir .. "/" .. name
        local stat = vim.uv.fs_stat(path)
        if ftype == "file" and stat and stat.mtime.sec < limit then
            if vim.uv.fs_unlink(path) then
                count = count + 1
            end
        end
    end
    vim.notify("Removed " .. count .. " undo files")
end, { desc = "Remove undo files older than 30 days" })
