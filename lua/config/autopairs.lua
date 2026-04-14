local autopairs = require("nvim-autopairs")

autopairs.setup({
  check_ts = true,  -- use treesitter to check for pairs
})

-- Connect autopairs to nvim-cmp so confirmed completions handle brackets correctly
local cmp_autopairs = require("nvim-autopairs.completion.cmp")
local cmp = require("cmp")
cmp.event:on("confirm_done", cmp_autopairs.on_confirm_done())
