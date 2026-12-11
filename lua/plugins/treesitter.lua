return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    build = ":TSUpdate",
    lazy = false,

    config = function()
      -- NOTE: this plugin now lives on the `main` branch, where the old
      -- `ensure_installed` / `auto_install` / `highlight.enable` options no
      -- longer exist. Parsers are installed explicitly and highlighting has
      -- to be started per buffer.
      require("nvim-treesitter").install({
        -- go
        "go",
        "gomod",
        "gosum",
        "gowork",
        -- core / tooling
        "lua",
        "vim",
        "vimdoc",
        "query",
        "bash",
        "json",
        "yaml",
        "toml",
        "gitcommit",
        "diff",
        "regex",
        -- other languages used in this setup
        "html",
        "css",
        "javascript",
        "typescript",
        "tsx",
        "python",
        "cpp",
        "htmldjango",
      })

      -- Start treesitter highlighting for every buffer that has a parser.
      -- `pcall` keeps filetypes without a parser on regular syntax.
      vim.api.nvim_create_autocmd("FileType", {
        desc = "Enable treesitter highlighting when a parser is available",
        callback = function(ev)
          pcall(vim.treesitter.start, ev.buf)
        end,
      })
    end,
  },
}