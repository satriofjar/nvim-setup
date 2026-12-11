# nvim-setup

Konfigurasi Neovim pribadi, dioptimalkan untuk **Go** (WMS backend) plus TypeScript/HTML/Python.

Dibangun di atas [lazy.nvim](https://github.com/folke/lazy.nvim), LSP bawaan Neovim 0.11+ (`vim.lsp.config` / `vim.lsp.enable`), none-ls, dan Treesitter branch `main`.

> 📌 Daftar semua shortcut ada di **[CHEATSHEET.md](CHEATSHEET.md)** — buka kalau lupa tombolnya.

## Persyaratan

| Tool | Untuk apa | Catatan |
|---|---|---|
| Neovim ≥ 0.11 | Config memakai API `vim.lsp.config`/`vim.lsp.enable` | |
| git | Bootstrap lazy.nvim | |
| Go ≥ 1.22 | gopls, gofumpt, goimports, dlv, dll | |
| Node.js + npm | prettier, tree-sitter CLI | |
| gcc (mingw-w64) | Kompilasi parser Treesitter | `CC=gcc` di-pin di `misc.lua` karena default Windows mencari `cl.exe` (MSVC) |

## Instalasi

```powershell
# Windows — clone langsung ke lokasi config
git clone git@github.com:satriofjar/nvim-setup.git "$env:LOCALAPPDATA\nvim"

# Linux / macOS
git clone git@github.com:satriofjar/nvim-setup.git ~/.config/nvim
```

Saat pertama kali dibuka, semuanya ter-setup otomatis:

1. **lazy.nvim** bootstrap sendiri + install semua plugin.
2. **Parser Treesitter** di-install otomatis oleh config (`go`, `gomod`, `gosum`, `gowork`, `lua`, dst) — butuh `tree-sitter` CLI dan gcc.
3. **mason-tool-installer** memasang gopls, golangci-lint, stylua, prettier, black, djlint.

### Tool eksternal yang tidak otomatis

Binari Go yang dipakai none-ls/dap di-install sebagai `.exe` asli ke `~/go/bin` (bukan lewat Mason — shim `.cmd`-nya tidak reliable saat di-spawn oleh Neovim di Windows):

```powershell
go install github.com/go-delve/delve/cmd/dlv@latest
go install github.com/cweill/gotests/gotests@latest
go install github.com/koron/iferr@latest
go install mvdan.cc/gofumpt@latest
go install golang.org/x/tools/cmd/goimports@latest
go install github.com/fatih/gomodifytags@latest
go install github.com/joshcarp/gi@latest   # :GoImpl
```

Atau dari dalam nvim: `:GoInstallDeps` (gopher.nvim).

**tree-sitter CLI** (wajib, untuk kompilasi parser):

```powershell
npm install -g tree-sitter-cli
# Windows: salin exe asli ke bin global npm (shim .cmd/.ps1 tidak bisa di-spawn nvim)
Copy-Item "$env:APPDATA\npm\node_modules\tree-sitter-cli\tree-sitter.exe" "$env:APPDATA\npm\tree-sitter.exe"
```

## Struktur

```
init.lua                  entry point: bootstrap lazy.nvim + require misc/autocmds/plugins
lua/
  misc.lua                opsi umum + keymap dasar (leader = Space)
  autocmds.lua            format-on-save untuk file .go
  util.lua                helper format single-authority (mengecualikan gopls)
  plugins/
    lsp.lua               LSP: gopls (staticcheck, gofumpt), ts_ls, pyright, clangd, lua_ls, css/html/emmet
    completion.lua        nvim-cmp + LuaSnip + autopairs
    treesitter.lua        parser install + vim.treesitter.start (API branch main)
    nonels.lua            formatter: goimports→gofumpt, stylua, prettier, black, djlint
    go.lua                gopher.nvim (:GoTestAdd, :GoTagAdd, :GoImpl, :GoIfErr, ...)
    dap.lua               nvim-dap + dap-ui + dap-go + virtual text
    mason-tools.lua       auto-install CLI tools lewat Mason
    telescope.lua          fuzzy finder
    nvimtree.lua          file tree (lazy-load)
    nvterm.lua            terminal float/horizontal/vertical
    bufferline.lua        tab-style buffer
    lualine.lua           statusline
    comment.lua           toggle komentar
    tokyonight.lua        colorscheme
```

## Alur kerja Go

| Kebutuhan | Solusi |
|---|---|
| Diagnostik | gopls + `staticcheck` + analisis `shadow`/`nilness` |
| Format | none-ls: `goimports` → `gofumpt`, otomatis saat simpan; gopls dikecualikan agar tidak dobel-format |
| Test | `:GoTestAdd` / `:GoTestsAll` / `<leader>dT` (debug test di kursor) |
| Debug | `<F5>` dengan nvim-dap + dlv, UI penuh (`<leader>du`) |
| Lint project | `golangci-lint` (CLI) — sesuai CI |

## Pemeliharaan

- Update plugin: `:Lazy update` (lazy-lock.json di-commit agar versi reproducible).
- Update parser: `:TSUpdate`.
- Update tool Mason: `:MasonToolsUpdate`.
- Cek kesehatan setup: `:checkhealth`.
- Jika `:TSUpdate` / `:TSInstall` error "lock appears stale": hapus isi `~\AppData\Local\tree-sitter\lock\`.
