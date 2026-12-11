# 🎮 Neovim Cheatsheet

`<leader>` = **Spasi**

## Buka / keluar

| Tombol | Fungsi |
|---|---|
| `:w` / `:q` / `:wq` | simpan / tutup / simpan+tutup |
| `:bd` / `<leader>x` | tutup buffer paksa |
| `Q` | dimatikan (biar gak kebuka ex mode) |

## Dasar editor

| Tombol | Mode | Fungsi |
|---|---|---|
| `jj` | insert | kembali ke normal mode |
| `<C-d>` / `<C-u>` | normal | setengah halaman turun/n naik, cursor tetap di tengah |
| `n` / `N` | normal | cari berikutnya/sebelumnya (tetap di tengah) |
| `<Esc>` | normal | hapus highlight pencarian |
| `J` | normal | gabung baris, cursor tidak lompat |
| `<` / `>` | visual | indent masuk/keluar (seleksi tetap terpilih) |
| `<leader>/` | normal/visual | toggle komentar baris |
| `gb` | visual | toggle komentar blok |
| `<leader>n` | normal | toggle line number |
| `<leader>rn` | normal | toggle relative line number |

## Window & terminal

| Tombol | Fungsi |
|---|---|
| `<C-h>` / `<C-l>` / `<C-j>` / `<C-k>` | pindah window kiri/kanan/bawah/atas |
| `<A-i>` | terminal **floating** (toggle) |
| `<A-h>` | terminal horizontal (toggle) |
| `<A-v>` | terminal vertikal (toggle) |
| `<C-x>` | keluar dari terminal mode |

## Buffer & file

| Tombol | Fungsi |
|---|---|
| `<Tab>` / `<S-Tab>` | buffer berikutnya / sebelumnya |
| `<leader>x` | tutup buffer |
| `<leader>j` | buka/tutup **file tree** |
| `<leader>e` | fokus ke file tree |

## Pencarian (Telescope)

| Tombol | Fungsi |
|---|---|
| `<leader>ff` | cari file (nama) |
| `<leader>fa` | cari semua file termasuk hidden & ignored |
| `<leader>fw` | cari teks di seluruh project (live grep) |
| `<leader>fb` | cari di buffer yang terbuka |
| `<leader>fz` | cari di buffer aktif |
| `<leader>fh` | cari di halaman help |

## LSP (aktif otomatis per bahasa)

| Tombol | Fungsi |
|---|---|
| `K` | dokumentasi simbol di kursor (hover) |
| `gd` | pergi ke definisi |
| `gD` | pergi ke deklarasi |
| `gi` | pergi ke implementasi |
| `gr` | daftar referensi |
| `<F2>` | rename simbol |
| `<leader>ca` | code action (quick fix, tambah struct tag, impl interface, ...) |
| `<C-K>` | signature help (parameter fungsi) |
| `<leader>E` | tampilkan diagnostic di floating window |
| `<C-p>` / `<A-p>` | diagnostic sebelumnya / berikutnya |
| `<leader>fm` | format buffer manual (file .go otomatis saat simpan) |

## Autocomplete (insert mode)

| Tombol | Fungsi |
|---|---|
| `<C-Space>` | tampilkan saran completion |
| `<C-9>` / `<C-0>` | pilih saran sebelumnya / berikutnya |
| `<Tab>` / `<S-Tab>` | next/prev saran, atau lompat dalam snippet |
| `<CR>` | terima saran |
| `<C-e>` | tutup popup completion |
| `<C-d>` / `<C-f>` | scroll dokumentasi bawah/atas |

## Debug (nvim-dap — khusus Go lewat dlv)

| Tombol | Fungsi |
|---|---|
| `<F5>` | mulai / lanjut debug |
| `<F10>` | step over |
| `<F11>` | step into |
| `<F12>` | step out |
| `<leader>db` | toggle breakpoint |
| `<leader>dB` | breakpoint bersyarat (conditional) |
| `<leader>dT` | debug test di bawah kursor |
| `<leader>du` | buka/tutup UI debug (variabel, stack, repl) |
| `<leader>dq` | hentikan sesi debug |
| `<leader>dr` | buka REPL |
| `<leader>dl` | jalankan sesi debug terakhir |

## Perintah Go (gopher.nvim)

| Perintah | Fungsi |
|---|---|
| `:GoTestAdd` | buat test untuk fungsi di kursor |
| `:GoTestsAll` | buat test semua fungsi |
| `:GoTestsExp` | buat test semua fungsi exported |
| `:GoTagAdd json` | tambah struct tag |
| `:GoTagRm json` | hapus struct tag |
| `:GoTagClear` | hapus semua tag |
| `:GoImpl` | buat stub implementasi interface |
| `:GoIfErr` | bungkus blok dengan penanganan `if err != nil` |
| `:GoCmt` | bungkus kode jadi komentar doc |
| `:GoJson` | ubah JSON jadi struct Go |
| `:GoMod tidy` | jalankan `go mod tidy` |
| `:GoGet <pkg>` | `go get` |
| `:GoInstallDeps` | install semua tool Go yang dibutuhkan plugin |

## Perintah manajemen setup

| Perintah | Fungsi |
|---|---|
| `:Lazy` | UI manajer plugin |
| `:Mason` | UI LSP/tool Mason |
| `:MasonToolsInstall` | pastikan semua tool terpasang |
| `:TSUpdate` | update parser treesitter |
| `:checkhealth` | diagnosis menyeluruh |
| `:GoInstallDeps` | install tool Go untuk gopher.nvim |
