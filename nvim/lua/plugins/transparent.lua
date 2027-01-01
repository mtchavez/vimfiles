return {
  "xiyaowong/transparent.nvim",
  lazy = false,
  -- The T3 Code terminal paints a plain background, so keep the theme's own there.
  enabled = vim.env.TERM_PROGRAM ~= "t3code",
  opts = {},
}
