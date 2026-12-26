-- Configure Snacks.nvim with terminal and bufferline features
-- Replaces toggleterm.nvim and bufferline.nvim
return {
  {
    "folke/snacks.nvim",
    opts = {
      -- Enable terminal feature
      terminal = {
        enabled = true,
        win = {
          position = "float",
          backdrop = 60,
          height = 0.8,
          width = 0.8,
        },
      },
      
      -- Other Snacks features you might want
      notifier = {
        enabled = true,
      },
      quickfile = {
        enabled = true,
      },
      scroll = {
        enabled = false, -- Disable smooth scrolling
      },
      statuscolumn = {
        enabled = true,
      },
      words = {
        enabled = true,
      },
    },
    
    keys = {
      -- Terminal keybinding (replaces toggleterm F4)
      {
        "<F4>",
        function()
          Snacks.terminal()
        end,
        desc = "Toggle Terminal (Snacks)",
      },
      {
        "<leader>ft",
        function()
          Snacks.terminal()
        end,
        desc = "Terminal (Snacks)",
      },
      
      -- Additional terminal keybindings
      {
        "<leader>fT",
        function()
          Snacks.terminal(nil, { cwd = vim.fn.expand("%:p:h") })
        end,
        desc = "Terminal (cwd)",
      },
      {
        "<c-/>",
        function()
          Snacks.terminal()
        end,
        desc = "Toggle Terminal",
        mode = { "n", "t" },
      },
      {
        "<c-_>",
        function()
          Snacks.terminal()
        end,
        desc = "which_key_ignore",
        mode = { "n", "t" },
      },
    },
  },
}
