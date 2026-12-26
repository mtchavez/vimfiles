return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        neocmake = {},
        -- zls = {
        --   mason = false,
        --   executable = "$HOME/.zvm/bin/zls",
        --   filetypes = { "zig", "zon" },
        --   settings = {
        --     zls = {
        --       enable_snippets = true,
        --     },
        --   },
        -- },
      },
    },
  },
}
