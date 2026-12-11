# nvim-setup

Personal Neovim configuration, optimized for **Go** development, plus TypeScript/HTML/Python.

Built on [lazy.nvim](https://github.com/folke/lazy.nvim), the built-in Neovim 0.11+ LSP API (`vim.lsp.config` / `vim.lsp.enable`), none-ls, and the `main` branch of nvim-treesitter.

> 📌 The full keymap reference lives in **[CHEATSHEET.md](CHEATSHEET.md)** — open it whenever you forget a shortcut.

## Requirements

| Tool | Used for | Notes |
|---|---|---|
| Neovim ≥ 0.11 | The config relies on `vim.lsp.config` / `vim.lsp.enable` | |
| git | lazy.nvim bootstrap | |
| Go ≥ 1.22 | gopls, gofumpt, goimports, dlv, etc. | |
| Node.js + npm | prettier, tree-sitter CLI | |
| gcc (mingw-w64) | Compiling treesitter parsers | `CC=gcc` is pinned in `misc.lua`; the Windows default looks for `cl.exe` (MSVC), which is not installed |

## Installation

```powershell
# Windows — clone straight into the config location
git clone git@github.com:satriofjar/nvim-setup.git "$env:LOCALAPPDATA\nvim"

# Linux / macOS
git clone git@github.com:satriofjar/nvim-setup.git ~/.config/nvim
```

On first launch, everything sets itself up automatically:

1. **lazy.nvim** bootstraps itself and installs all plugins.
2. **Treesitter parsers** are installed by the config itself (`go`, `gomod`, `gosum`, `gowork`, `lua`, etc.) — requires the `tree-sitter` CLI and gcc.
3. **mason-tool-installer** installs gopls, golangci-lint, stylua, prettier, black, djlint.

### External tools that are not automatic

The Go binaries used by none-ls/dap are installed as real `.exe` files into `~/go/bin` (not via Mason — its `.cmd` shims are unreliable when spawned by Neovim on Windows):

```powershell
go install github.com/go-delve/delve/cmd/dlv@latest
go install github.com/cweill/gotests/gotests@latest
go install github.com/koron/iferr@latest
go install mvdan.cc/gofumpt@latest
go install golang.org/x/tools/cmd/goimports@latest
go install github.com/fatih/gomodifytags@latest
go install github.com/joshcarp/gi@latest   # :GoImpl
```

Or from inside nvim: `:GoInstallDeps` (gopher.nvim).

**tree-sitter CLI** (required, for compiling parsers):

```powershell
npm install -g tree-sitter-cli
# Windows: copy the real exe into the global npm bin (the .cmd/.ps1 shims cannot be spawned by nvim)
Copy-Item "$env:APPDATA\npm\node_modules\tree-sitter-cli\tree-sitter.exe" "$env:APPDATA\npm\tree-sitter.exe"
```

## Structure

```
init.lua                  entry point: bootstrap lazy.nvim + require misc/autocmds/plugins
lua/
  misc.lua                common options + base keymaps (leader = Space)
  autocmds.lua            format-on-save for .go files
  util.lua                single-authority format helper (excludes gopls)
  plugins/
    lsp.lua               LSP: gopls (staticcheck, gofumpt), ts_ls, pyright, clangd, lua_ls, css/html/emmet
    completion.lua        nvim-cmp + LuaSnip + autopairs
    treesitter.lua        parser install + vim.treesitter.start (main-branch API)
    nonels.lua            formatters: goimports→gofumpt, stylua, prettier, black, djlint
    go.lua                gopher.nvim (:GoTestAdd, :GoTagAdd, :GoImpl, :GoIfErr, ...)
    dap.lua               nvim-dap + dap-ui + dap-go + virtual text
    mason-tools.lua       auto-install CLI tools via Mason
    telescope.lua          fuzzy finder
    nvimtree.lua          file tree (lazy-loaded)
    nvterm.lua            float/horizontal/vertical terminals
    bufferline.lua        tab-style buffers
    lualine.lua           statusline
    comment.lua           comment toggling
    tokyonight.lua        colorscheme
```

## Go workflow

| Need | Solution |
|---|---|
| Diagnostics | gopls with `staticcheck` plus `shadow`/`nilness` analyses |
| Formatting | none-ls: `goimports` → `gofumpt`, automatically on save; gopls is excluded to avoid double formatting |
| Tests | `:GoTestAdd` / `:GoTestsAll` / `<leader>dT` (debug the test under the cursor) |
| Debugging | `<F5>` with nvim-dap + dlv, full UI (`<leader>du`) |
| Project lint | `golangci-lint` (CLI) — matches CI |

## Maintenance

- Update plugins: `:Lazy update` (lazy-lock.json is committed to keep versions reproducible).
- Update parsers: `:TSUpdate`.
- Update Mason tools: `:MasonToolsUpdate`.
- Full health check: `:checkhealth`.
- If `:TSUpdate` / `:TSInstall` fails with "lock appears stale": delete the contents of `~\AppData\Local\tree-sitter\lock\`.
