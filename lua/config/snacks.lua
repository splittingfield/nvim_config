-- Disable all animations globally — this config has no use for them
vim.g.snacks_animate = false

require("snacks").setup({
  -- Fuzzy finder — the main reason snacks is here
  picker = {
    enabled = true,
    layout = {
      preset = "default",  -- centered floating window
      preview = true,
    },
    matcher = {
      frecency = true,  -- boost recently/frequently used files in ranking
    },
  },

  -- Silently disable heavy features (treesitter, syntax, completion) for
  -- files over 1.5 MB or with very long lines (e.g. minified JS)
  bigfile = { enabled = true },

  -- Read the first file passed on the command line before the UI is drawn,
  -- making startup feel faster on cold opens
  quickfile = { enabled = true },

  -- Highlight all references to the word under the cursor via LSP.
  -- Useful when reading unfamiliar code.
  words = {
    enabled = true,
    debounce = 200,
    notify_jump = false,
    notify_end = false,  -- suppress "no more references" message
    modes = { "n" },    -- normal mode only; insert/command is noisy
  },

  -- Everything below is explicitly off — snacks has many components and
  -- we do not want them silently activating.
  dashboard    = { enabled = false },
  notifier     = { enabled = false },
  indent       = { enabled = false },
  scroll       = { enabled = false },
  statuscolumn = { enabled = false },
  explorer     = { enabled = false },
  lazygit      = { enabled = false },
  terminal     = { enabled = false },
  zen          = { enabled = false },
  dim          = { enabled = false },
  input        = { enabled = false },
  scratch      = { enabled = false },
  git          = { enabled = false },
  gitbrowse    = { enabled = false },
  image        = { enabled = false },
  bufdelete    = { enabled = false },
  rename       = { enabled = false },
  scope        = { enabled = false },
  toggle       = { enabled = false },
})
