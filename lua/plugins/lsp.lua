return {
  {
    "williamboman/mason.nvim",
    config = function()
      require("mason").setup()
    end,
  },

  {
    "williamboman/mason-lspconfig.nvim",
    config = function()
      require("mason-lspconfig").setup({
        ensure_installed = {
          "lua_ls",
          "cssls",
          "html",
          "emmet_ls",
          "ts_ls",
          "pyright",
          "clangd",
          "gopls",
        },
      })
    end,
  },

  {
    "neovim/nvim-lspconfig",
    config = function()

      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      -- hover ui
      vim.lsp.handlers["textDocument/hover"] =
        vim.lsp.with(vim.lsp.handlers.hover, { border = "rounded" })

      -- emmet
      local emmetCapabilities = vim.lsp.protocol.make_client_capabilities()
      emmetCapabilities.textDocument.completion.completionItem.snippetSupport = true

      vim.lsp.config("emmet_ls", {
        capabilities = emmetCapabilities,
        filetypes = {
          "css",
          "html",
          "javascript",
          "javascriptreact",
          "sass",
          "scss",
          "typescriptreact",
          "htmldjango",
        },
      })

      vim.lsp.config("html", {
        capabilities = capabilities,
      })

      vim.lsp.config("cssls", {
        capabilities = capabilities,
      })

      vim.lsp.config("lua_ls", {
        capabilities = capabilities,
        settings = {
          Lua = {
            diagnostics = {
              globals = { "vim" },
            },
          },
        },
      })

      vim.lsp.config("ts_ls", {
        capabilities = capabilities,
      })

      vim.lsp.config("pyright", {
        capabilities = capabilities,
      })

      vim.lsp.config("clangd", {
        capabilities = capabilities,
      })

      vim.lsp.config("gopls", {
        capabilities = capabilities,
        settings = {
          gopls = {
            -- deeper analysis than the gopls defaults
            staticcheck = true,
            analyses = {
              unusedparams = true,
              shadow = true,
              nilness = true,
            },
            -- snippet placeholders for function arguments
            usePlaceholders = true,
            completeUnimported = true,
            -- keep the generated code style aligned with the formatter below
            gofumpt = true,
          },
        },
      })

      -- enable servers
      vim.lsp.enable({
        "emmet_ls",
        "html",
        "cssls",
        "lua_ls",
        "ts_ls",
        "pyright",
        "clangd",
        "gopls",
      })

      -- keymaps
      local opts = { noremap = true, silent = true }

      vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
      vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
      vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)
      vim.keymap.set("n", "gi", vim.lsp.buf.implementation, opts)
      vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)
      vim.keymap.set("n", "<C-p>", vim.diagnostic.goto_prev, opts)
      vim.keymap.set("n", "<A-p>", vim.diagnostic.goto_next, opts)
      vim.keymap.set("n", "<F2>", vim.lsp.buf.rename, opts)
      vim.keymap.set("n", "<C-K>", vim.lsp.buf.signature_help, opts)
      vim.keymap.set("n", "gr", vim.lsp.buf.references, opts)
      vim.keymap.set("n", "<leader>E", vim.diagnostic.open_float, opts)

    end,
  },
}
