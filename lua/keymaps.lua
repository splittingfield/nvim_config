vim.g.mapleader = ","
vim.g.maplocalleader = ","

local map = function(mode, lhs, rhs, opts)
  opts = opts or {}
  opts.noremap = true
  opts.silent = true
  vim.keymap.set(mode, lhs, rhs, opts)
end

-- NERDTree
map("n", "<leader>e", ":NERDTreeToggle<CR>",   { desc = "Toggle file tree" })
map("n", "<leader>E", ":NERDTreeFind<CR>",      { desc = "Reveal current file in tree" })

-- Window navigation
map("n", "<C-h>", "<C-w>h", { desc = "Move to left window" })
map("n", "<C-j>", "<C-w>j", { desc = "Move to lower window" })
map("n", "<C-k>", "<C-w>k", { desc = "Move to upper window" })
map("n", "<C-l>", "<C-w>l", { desc = "Move to right window" })

-- Window resizing
map("n", "<C-Up>",    ":resize +2<CR>",          { desc = "Increase window height" })
map("n", "<C-Down>",  ":resize -2<CR>",           { desc = "Decrease window height" })
map("n", "<C-Left>",  ":vertical resize -2<CR>",  { desc = "Decrease window width" })
map("n", "<C-Right>", ":vertical resize +2<CR>",  { desc = "Increase window width" })

-- Buffer navigation
map("n", "<S-l>", ":bnext<CR>",     { desc = "Next buffer" })
map("n", "<S-h>", ":bprevious<CR>", { desc = "Previous buffer" })
map("n", "<leader>bd", ":bdelete<CR>", { desc = "Delete buffer" })

-- Move lines in visual mode
map("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
map("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

-- Keep cursor centered when jumping
map("n", "<C-d>", "<C-d>zz", { desc = "Scroll down half page (centered)" })
map("n", "<C-u>", "<C-u>zz", { desc = "Scroll up half page (centered)" })
map("n", "n",     "nzzzv",   { desc = "Next search result (centered)" })
map("n", "N",     "Nzzzv",   { desc = "Prev search result (centered)" })

-- Clear search highlight
map("n", "<Esc>", ":nohlsearch<CR>", { desc = "Clear search highlight" })

-- LSP (only active when an LSP is attached — safe to define unconditionally)
map("n", "gd",         vim.lsp.buf.definition,      { desc = "Go to definition" })
map("n", "gD",         vim.lsp.buf.declaration,      { desc = "Go to declaration" })
map("n", "gr",         vim.lsp.buf.references,        { desc = "Go to references" })
map("n", "gi",         vim.lsp.buf.implementation,    { desc = "Go to implementation" })
map("n", "K",          vim.lsp.buf.hover,             { desc = "Hover documentation" })
map("n", "<leader>rn", vim.lsp.buf.rename,            { desc = "Rename symbol" })
map("n", "<leader>ca", vim.lsp.buf.code_action,       { desc = "Code action" })
map("n", "<leader>f",  vim.lsp.buf.format,            { desc = "Format buffer" })

-- Diagnostics
map("n", "[d", vim.diagnostic.goto_prev, { desc = "Previous diagnostic" })
map("n", "]d", vim.diagnostic.goto_next, { desc = "Next diagnostic" })
map("n", "<leader>d", vim.diagnostic.open_float, { desc = "Show diagnostic" })

-- Snacks picker (fuzzy search)
-- Snacks is a global set up by snacks.nvim; these are safe to define here.
map("n", "<leader>ff", function() Snacks.picker.files() end,       { desc = "Find files" })
map("n", "<leader>fr", function() Snacks.picker.recent() end,      { desc = "Recent files" })
map("n", "<leader>fb", function() Snacks.picker.buffers() end,     { desc = "Open buffers" })
map("n", "<leader>fg", function() Snacks.picker.grep() end,        { desc = "Live grep" })
map("n", "<leader>fw", function() Snacks.picker.grep_word() end,   { desc = "Grep word under cursor" })
map("n", "<leader>fl", function() Snacks.picker.lines() end,       { desc = "Search lines in buffer" })
map("n", "<leader>fd", function() Snacks.picker.diagnostics() end, { desc = "Diagnostics" })
map("n", "<leader>fh", function() Snacks.picker.help() end,        { desc = "Help tags" })
map("n", "<leader>fs", function() Snacks.picker.lsp_symbols() end, { desc = "LSP symbols" })
