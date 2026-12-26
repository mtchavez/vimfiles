return {
  "stevearc/conform.nvim",
  opts = {
    formatters_by_ft = {
      go = { "goimports", "gofumpt" },
      eruby = { "htmlbeautifier" },
      ruby = { "rubyfmt" },
      markdown = { "markdownlint" },
      yaml = { "yamlfix" },
      javascript = { "prettierd", "prettier" },
      typescript = { "prettierd", "prettier" },
      json = { "jq" },
      zig = { "zigfmt" },
      glsl = { "clang_format" },
      vert = { "clang_format" },
      tesc = { "clang_format" },
      tese = { "clang_format" },
      frag = { "clang_format" },
      geom = { "clang_format" },
      comp = { "clang_format" },
    },
  },
}
