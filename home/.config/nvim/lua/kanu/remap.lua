vim.g.mapleader = " "
vim.g.maplocalleader = " "

local map = vim.keymap.set

-- Your originals
map("n", "<leader>pv", vim.cmd.Ex, { desc = "File explorer (netrw)" })

-- Move selected lines up/down
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Keep the cursor centred when jumping
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")
map("n", "n", "nzzzv")
map("n", "N", "Nzzzv")

-- Paste over a selection without losing what you copied
map("x", "<leader>P", [["_dP]], { desc = "Paste without yanking" })

-- Splits
map("n", "<C-h>", "<C-w>h", { desc = "Window left" })
map("n", "<C-j>", "<C-w>j", { desc = "Window down" })
map("n", "<C-k>", "<C-w>k", { desc = "Window up" })
map("n", "<C-l>", "<C-w>l", { desc = "Window right" })

-- Diagnostics
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<CR>")
