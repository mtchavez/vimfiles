-- Disable redundant plugins to reduce plugin count
return {
  -- nvim-rip-substitute: Redundant with grug-far.nvim
  { "chrisgrieser/nvim-rip-substitute", enabled = false },

  -- CopilotChat: Using codecompanion.nvim instead
  { "CopilotChat.nvim", enabled = false },

  -- toggleterm.nvim: Replaced by Snacks terminal
  { "akinsho/toggleterm.nvim", enabled = false },

}
