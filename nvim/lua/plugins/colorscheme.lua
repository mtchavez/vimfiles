return {
  -- Tokyo Night colorscheme
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    opts = {
      style = "moon",
      styles = {
        keywords = { italic = true },
        comments = { italic = true },
        functions = { italic = true },
      },
    },
  },

  -- Disabled colorschemes (removed to reduce plugin count)
  { "catppuccin/nvim", enabled = false },
  { "rose-pine/neovim", enabled = false },
  { "rebelot/kanagawa.nvim", enabled = false },

  -- Set tokyonight-moon as default colorscheme
  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "tokyonight-moon",
    },
  },
}
