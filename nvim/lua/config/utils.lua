local M = {}

---Set a keymap with a description, silent by default.
function M.map(mode, lhs, rhs, desc, opts)
    local defaults = { silent = true, desc = desc }
    vim.keymap.set(mode, lhs, rhs, vim.tbl_extend("force", defaults, opts or {}))
end

---Set a Normal mode keymap.
function M.nmap(lhs, rhs, desc, opts)
    M.map("n", lhs, rhs, desc, opts)
end

---Create an augroup with a "user_" prefix.
function M.augroup(name, clear)
    return vim.api.nvim_create_augroup("user_" .. name, { clear = clear ~= false })
end

return M
