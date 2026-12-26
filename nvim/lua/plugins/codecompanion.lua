--[[
return {
  "olimorris/codecompanion.nvim",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-treesitter/nvim-treesitter",
  },
  config = function()
    require("codecompanion").setup({
      strategies = {
        chat = {
          adapter = "anthropic",
        },
        inline = {
          adapter = "anthropic",
        },
        agent = {
          adapter = "anthropic",
        },
      },
      adapters = {
        anthropic = function()
          return require("codecompanion.adapters").extend("anthropic", {
            env = {
              api_key = "ANTHROPIC_API_KEY",
            },
          })
        end,
      },
      display = {
        chat = {
          window = {
            layout = "vertical", -- float|vertical|horizontal|buffer
          },
        },
      },
      opts = {
        log_level = "INFO", -- Change to "DEBUG" or "TRACE" for troubleshooting
      },
    })
  end,
  keys = {
    -- Chat commands
    {
      "<leader>cc",
      "<cmd>CodeCompanionChat Toggle<cr>",
      mode = { "n", "v" },
      desc = "Toggle CodeCompanion Chat",
    },
    {
      "<leader>ca",
      "<cmd>CodeCompanionActions<cr>",
      mode = { "n", "v" },
      desc = "CodeCompanion Actions",
    },
    -- Inline assistant
    {
      "<leader>ci",
      "<cmd>CodeCompanion<cr>",
      mode = { "n", "v" },
      desc = "CodeCompanion Inline",
    },
    -- Quick chat
    {
      "<leader>cq",
      function()
        vim.ui.input({ prompt = "Quick Chat: " }, function(input)
          if input and input ~= "" then
            vim.cmd("CodeCompanionChat " .. input)
          end
        end)
      end,
      mode = { "n", "v" },
      desc = "CodeCompanion Quick Chat",
    },
    -- Add selected code to chat
    {
      "<leader>cx",
      "<cmd>CodeCompanionChat Add<cr>",
      mode = "v",
      desc = "Add to CodeCompanion Chat",
    },
  },
}
--]]

return {}
