-- set leader key ke spasi
vim.g.mapleader = " "


-- set clipboard options
vim.opt.clipboard = "unnamedplus"

-- keep undo history across sessions
vim.opt.undofile = true

-- ask instead of failing when a buffer has unsaved changes
vim.opt.confirm = true

-- open splits to the right / below, like most code editors
vim.opt.splitright = true
vim.opt.splitbelow = true

-- search: case-insensitive unless the pattern contains uppercase
vim.opt.ignorecase = true
vim.opt.smartcase = true

-- set ukuran tab menjadi 4 spasi
vim.o.tabstop = 4
vim.o.expandtab = true
vim.o.softtabstop = 4
vim.o.shiftwidth = 4

-- Map jj to normal mode
vim.keymap.set('i', 'jj', '<Esc>', { noremap = true })


-- set relative line number
-- vim.wo.relativenumber = true
vim.wo.number = true

-- line break
vim.opt.breakindent = true
vim.opt.formatoptions:remove "t"
vim.opt.linebreak = true

-- incremental search
vim.opt.incsearch = true

-- terminal color
vim.opt.termguicolors = true

-- tree-sitter CLI (used by nvim-treesitter to build parsers) requires a working
-- C compiler; its Windows default (cl.exe) is not available here, so pin gcc.
if vim.fn.executable("gcc") == 1 then
  vim.env.CC = "gcc"
end

-- tampilin minimal 10 line terbawah pas scroll, kaya padding
vim.opt.scrolloff = 10

vim.opt.signcolumn = "yes"
vim.opt.isfname:append "@-@"
vim.opt.updatetime = 50

-- keymap pindah pindah window
-- pindah ke kiri
vim.keymap.set("n", "<C-h>", "<C-w>h", {})
-- pindah ke kanan
vim.keymap.set("n", "<C-l>", "<C-w>l", {})
-- pindah ke bawah
vim.keymap.set("n", "<C-j>", "<C-w>j", {})
-- pindah ke atas
vim.keymap.set("n", "<C-k>", "<C-w>k", {})

-- keymap untuk indent
vim.keymap.set("v", "<", "<gv", {})
vim.keymap.set("v", ">", ">gv", {})

-- escape terminal mode
vim.keymap.set("t", "<C-x>", vim.api.nvim_replace_termcodes("<C-\\><C-N>", true, true, true))

-- line number
-- toggle lineNumber
vim.keymap.set("n", "<leader>n", "<cmd> set nu! <CR>")
-- toggle relativelinenumber
vim.keymap.set("n", "<leader>rn", "<cmd> set rnu! <CR>")

-- matiin shift Q
vim.keymap.set("n", "Q", "<nop>")

-- biar text gak terlalu mepet ke bawah pas scroll
vim.keymap.set("n", "<C-d>", "<C-d>zz")

-- biar text gak terlalu mepet ke atas pas scroll
vim.keymap.set("n", "<C-u>", "<C-u>zz")

vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")
vim.keymap.set("n", "J", "mzJ`z")

-- clear search highlight
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<CR>", { silent = true })

-- NOTE: rename is <F2> (see lsp.lua). <leader>rn stays bound to the
-- relative-number toggle above, so <F2> renames and <leader>rn toggles numbers.
