return {
    -- installs CLI tools (gopls, golangci-lint, formatters) that are missing
    -- from PATH.
    --
    -- Go binaries used directly by none-ls / nvim-dap (gofumpt, goimports,
    -- gomodifytags, impl, dlv) are NOT installed here: they live in
    -- %USERPROFILE%\go\bin as real .exe files. Mason only provides .cmd shims on
    -- Windows, which are unreliable when spawned by jobstart().
    {
        "WhoIsSethDaniel/mason-tool-installer.nvim",
        dependencies = { "williamboman/mason.nvim" },
        opts = {
            ensure_installed = {
                -- go
                "gopls",
                "golangci-lint",
                -- formatters used by none-ls
                "stylua",
                "prettier",
                "black",
                "djlint",
            },
            run_on_start = true,
        },
    },
}