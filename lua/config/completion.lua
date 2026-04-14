local cmp = require("cmp")

cmp.setup({
  mapping = cmp.mapping.preset.insert({
    ["<C-Space>"] = cmp.mapping.complete(),
    ["<C-e>"]     = cmp.mapping.abort(),
    ["<CR>"]      = cmp.mapping.confirm({ select = false }),
    ["<C-n>"]     = cmp.mapping.select_next_item(),
    ["<C-p>"]     = cmp.mapping.select_prev_item(),
    ["<C-d>"]     = cmp.mapping.scroll_docs(4),
    ["<C-u>"]     = cmp.mapping.scroll_docs(-4),
  }),
  sources = cmp.config.sources({
    { name = "nvim_lsp" },
  }, {
    { name = "buffer", keyword_length = 3 },
  }),
  window = {
    completion    = cmp.config.window.bordered(),
    documentation = cmp.config.window.bordered(),
  },
  formatting = {
    format = function(entry, item)
      local source_labels = {
        nvim_lsp = "[LSP]",
        buffer   = "[buf]",
      }
      item.menu = source_labels[entry.source.name] or ""
      return item
    end,
  },
})
