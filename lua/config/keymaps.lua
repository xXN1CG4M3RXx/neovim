-- Keymaps (leader = Space)

local map = vim.keymap.set
local opts = { noremap = true, silent = true }

-- Window navigation (IDE-style)
map("n", "<C-h>", "<C-w>h", opts)
map("n", "<C-j>", "<C-w>j", opts)
map("n", "<C-k>", "<C-w>k", opts)
map("n", "<C-l>", "<C-w>l", opts)

-- Buffers
map("n", "<leader>[", "<cmd>bprevious<CR>", opts)
map("n", "<leader>]", "<cmd>bnext<CR>", opts)
map("n", "<leader>q", "<cmd>bdelete<CR>", opts)

-- Better defaults
map("n", "<Esc>", "<cmd>nohlsearch<CR>", opts)
map("n", "j", "v:count == 0 ? 'gj' : 'j'", { expr = true, silent = true })
map("n", "k", "v:count == 0 ? 'gk' : 'k'", { expr = true, silent = true })
map("n", "<C-d>", "<C-d>zz", opts)
map("n", "<C-u>", "<C-u>zz", opts)
map("n", "n", "nzzzv", opts)
map("n", "N", "Nzzzv", opts)

-- Keep the cursor in place when joining lines
map("n", "J", "mzJ`z", opts)

-- Move lines (visual)
map("v", "J", ":m '>+1<CR>gv=gv", opts)
map("v", "K", ":m '<-2<CR>gv=gv", opts)

-- Terminal escape
map("t", "<Esc>", "<C-\\><C-n>", opts)

-- Quick save
map("n", "<C-s>", "<cmd>write<CR>", opts)
