return {
    "nvimtools/none-ls.nvim",
    dependencies = { "nvim-lua/plenary.nvim" },
    config = function()
        local null_ls = require("null-ls")

        null_ls.setup({
            sources = {
                -- lua
                null_ls.builtins.formatting.stylua,

                -- golang
                -- These two run sequentially in this order: goimports fixes the
                -- import block first, then gofumpt formats. Don't add another Go
                -- formatter here and don't let gopls format as well.
                null_ls.builtins.code_actions.gomodifytags,
                null_ls.builtins.code_actions.impl,
                null_ls.builtins.formatting.goimports,
                null_ls.builtins.formatting.gofumpt,

                -- python
                null_ls.builtins.formatting.black,
                null_ls.builtins.formatting.djlint.with({
                    filetypes = { "htmldjango" },
                    extra_args = { "--indent", "3" }, -- Optional: specify indentation
                }),

                -- prettier
                null_ls.builtins.formatting.prettier.with({
                    filetypes = { "css", "html", "javascript", "typescript", "json", "yaml" },

                    dynamic_command = function()
                        return "prettier"
                    end,
                }),

                -- Project-wide Go lint is available as the `golangci-lint` CLI and
                -- matches CI. It is intentionally NOT wired in as a diagnostic
                -- source: it is slow on larger packages. Enable it temporarily
                -- when you need it:
                --
                -- null_ls.builtins.diagnostics.golangcilint.with({
                --     extra_args = { "--timeout", "2m" },
                -- }),
            },
        })

        vim.keymap.set("n", "<leader>fm", function()
            require("util").format()
        end, { noremap = true, silent = true, desc = "Format buffer" })
    end,
}