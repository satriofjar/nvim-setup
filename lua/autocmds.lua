-- Filetype specific autocommands.

-- Format Go buffers on save through none-ls (goimports -> gofumpt).
-- Remove this block if you prefer manual <leader>fm only.
local go_format = vim.api.nvim_create_augroup("GoFormatOnSave", { clear = true })

vim.api.nvim_create_autocmd("BufWritePre", {
    group = go_format,
    pattern = "*.go",
    desc = "Format Go buffers on save",
    callback = function(ev)
        require("util").format({ bufnr = ev.buf })
    end,
})