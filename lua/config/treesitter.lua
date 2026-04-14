-- nvim-treesitter (post-2024 rewrite) manages parser installation only.
-- The old nvim-treesitter.configs module no longer exists.
-- Treesitter highlighting is enabled per-buffer via vim.treesitter.start().
require("nvim-treesitter").setup()

-- Enable treesitter highlighting for each supported filetype.
-- Falls back silently if a parser is not yet installed.
local group = vim.api.nvim_create_augroup("TreesitterHighlight", { clear = true })
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = { "typescript", "typescriptreact", "javascript", "go", "markdown", "lua" },
  callback = function(args)
    pcall(vim.treesitter.start, args.buf)
  end,
})

-- Parsers are installed manually: :TSInstall typescript javascript go markdown markdown_inline lua
-- Compiled parser binaries live in stdpath('data')/site/parser/ (outside this repo)
