-- NERDTree is a Vimscript plugin; configured via vim.g (g: variables).
-- Keybindings are in lua/keymaps.lua.
vim.g.NERDTreeShowHidden = 1
vim.g.NERDTreeMinimalUI = 1
vim.g.NERDTreeWinSize = 30
vim.g.NERDTreeIgnore = { "node_modules", "\\.git$", "\\.DS_Store" }
vim.g.NERDTreeStatusline = ""

-- Open NERDTree automatically when nvim is launched with no file arguments.
-- When a file is given (nvim filename), leave NERDTree closed.
local open_group = vim.api.nvim_create_augroup("NERDTreeAutoOpen", { clear = true })
vim.api.nvim_create_autocmd("VimEnter", {
  group = open_group,
  callback = function()
    if vim.fn.argc() == 0 then
      vim.cmd("NERDTree")
    end
  end,
})

-- Close Neovim if NERDTree is the only window remaining
local group = vim.api.nvim_create_augroup("NERDTreeAutoClose", { clear = true })
vim.api.nvim_create_autocmd("BufEnter", {
  group = group,
  callback = function()
    if vim.fn.tabpagenr("$") == 1
      and vim.fn.winnr("$") == 1
      and vim.bo.filetype == "nerdtree" then
      vim.cmd("quit")
    end
  end,
})
