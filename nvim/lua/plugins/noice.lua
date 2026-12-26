-- noice.nvim enabled for the cmdline popup; notifications still go to Snacks notifier
-- (noice's "notify" view routes through vim.notify, which Snacks owns).
return {
  { "folke/noice.nvim", enabled = true },
  -- ponytail: nvim-notify stays off, Snacks notifier covers it
  { "rcarriga/nvim-notify", enabled = false },
}
