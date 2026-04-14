require("render-markdown").setup({
  -- Render in normal mode only; insert mode shows raw markdown for editing.
  render_modes = { "n", "c" },
  -- Disable anti_conceal so render-markdown does not remove its own rendering
  -- on the cursor line as you navigate — prevents table columns from shifting.
  anti_conceal = { enabled = false },
  sign = { enabled = false },
  -- Prevent Neovim from revealing concealed text on the cursor line.
  -- render-markdown resets concealcursor on every render; "nc" keeps the
  -- rendered view intact while navigating in normal and command mode.
  win_options = {
    concealcursor = { rendered = "nc" },
  },
})
