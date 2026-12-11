local M = {}

-- Format a buffer through a single authority.
--
-- For Go the formatter chain lives in none-ls (goimports -> gofumpt), so gopls
-- is excluded here. Without this filter `vim.lsp.buf.format()` would run gopls
-- and none-ls back to back, which makes the result depend on which of the two
-- ran last.
function M.format(opts)
    opts = opts or {}

    vim.lsp.buf.format(vim.tbl_extend("force", {
        async = false,
        filter = function(client)
            return client.name ~= "gopls"
        end,
    }, opts))
end

return M