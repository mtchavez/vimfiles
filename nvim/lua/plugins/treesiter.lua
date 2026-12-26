return {
  {
    "nvim-treesitter/nvim-treesitter",
    dependencies = { "RRethy/nvim-treesitter-endwise" },
    opts = function(_, opts)
      opts.endwise = { enable = true }
      opts.highlight = {
        enable = true,
        disable = { "markdown", "markdown_inline" },
        additional_vim_regex_highlighting = false, -- Disable vim regex highlighting for performance
      }
      opts.indent = { enable = true, disable = { "yaml", "ruby" } }
      opts.ensure_installed = {
        "bash",
        "cmake",
        "cpp",
        "elixir",
        "embedded_template",
        "html",
        "javascript",
        "json",
        "lua",
        "python",
        "query",
        "regex",
        "ron",
        "ruby",
        "rust",
        "tsx",
        "typescript",
        "vim",
        "yaml",
        "zig",
      }
    end,
  },
}
