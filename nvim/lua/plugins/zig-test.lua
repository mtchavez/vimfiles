-- neotest-zig's bundled test runner targets Zig <=0.14 (std.io.getStdErr,
-- getStderrMutex, GeneralPurposeAllocator) and does not compile on 0.16.
-- Upstream is unmaintained (last commit Mar 2025), so run `zig build test` directly.
return {
  { "lawrence-laz/neotest-zig", enabled = false },
  {
    "nvim-neotest/neotest",
    optional = true,
    opts = { adapters = { ["neotest-zig"] = false } },
  },
  {
    "folke/snacks.nvim",
    keys = {
      {
        "<leader>tz",
        function()
          -- ponytail: interactive=false keeps the window open after exit so the summary is readable
          Snacks.terminal("zig build test --summary all", { interactive = false })
        end,
        desc = "Zig: Run Tests",
      },
    },
  },
}
