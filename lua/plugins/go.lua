return {
    -- go specific commands: :GoTest, :GoAddTags, :GoImpl, :GoIfErr, :GoModTidy
    {
        "olexsmir/gopher.nvim",
        ft = "go",
        build = ":silent! GoInstallDepsSync",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "MunifTanjim/nui.nvim",
        },
        config = function()
            require("gopher").setup({})
        end,
    },
}