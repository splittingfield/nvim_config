-- LSP configuration using vim.lsp.config + vim.lsp.enable (Neovim 0.11+ API).
-- nvim-lspconfig provides the server definitions in its lsp/ directory;
-- we just override/extend them here and call vim.lsp.enable().

local capabilities = require("cmp_nvim_lsp").default_capabilities()

-- Apply capabilities to all servers at once
vim.lsp.config("*", {
  capabilities = capabilities,
})

-- TypeScript / JavaScript
-- Mason package: typescript-language-server
-- Install: :MasonInstall typescript-language-server
vim.lsp.enable("ts_ls")

-- Go
-- Mason package: gopls
-- Install: :MasonInstall gopls
vim.lsp.config("gopls", {
  settings = {
    gopls = {
      analyses = { unusedparams = true },
      staticcheck = true,
    },
  },
})
vim.lsp.enable("gopls")

-- Markdown
-- Mason package: marksman
-- Install: :MasonInstall marksman
vim.lsp.enable("marksman")

-- Diagnostics display
vim.diagnostic.config({
  virtual_text = true,
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
})

-- Mason setup (UI for installing language servers — run :Mason to open)
require("mason").setup({
  ui = { border = "rounded" },
})

require("mason-lspconfig").setup({
  -- Servers are installed manually via :MasonInstall, not auto-installed here.
  ensure_installed = {},
  automatic_installation = false,
})

-- Go: format on save
local go_group = vim.api.nvim_create_augroup("GoFormat", { clear = true })
vim.api.nvim_create_autocmd("BufWritePre", {
  group = go_group,
  pattern = "*.go",
  callback = function()
    vim.lsp.buf.format({ async = false })
  end,
})
