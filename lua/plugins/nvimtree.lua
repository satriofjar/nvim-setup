return {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    -- lazy-loaded: the tree is only set up on first use instead of at startup
    lazy = true,
    cmd = {
        "NvimTreeToggle",
        "NvimTreeFocus",
        "NvimTreeFindFile",
    },
    keys = {
        { "<leader>j", "<cmd>NvimTreeToggle<cr>", desc = "Toggle file tree" },
        { "<leader>e", "<cmd>NvimTreeFocus<cr>", desc = "Focus file tree" },
    },
    dependencies = {
        "nvim-tree/nvim-web-devicons",
    },
    -- empty opts triggers `require("nvim-tree").setup({})`
    opts = {},
}
