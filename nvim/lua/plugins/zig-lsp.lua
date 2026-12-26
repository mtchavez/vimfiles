-- return {
--   {
--     "neovim/nvim-lspconfig",
--     opts = {
--       servers = {
--         zls = {
--           mason = false,
--           semantic_tokens = "partial",
--         },
--       },
--     },
--   },
-- }
return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        zls = {
          -- path = "/path/to/zls",  -- Update with the path to your built zls
          zig_exe_path = vim.fn.expand("~/.zvm/master/zig"),
          zig_lib_path = vim.fn.expand("~/.zvm/master/lib"),
          mason = false,
          enableAutofix = true,
          enable_snippets = true,
          enable_ast_check_diagnostics = true,
          enable_semantic_tokens = true,
          enable_inlay_hints = true,
        },
      },
    },
  },
}
-- vim.diagnostic.config({
--   virtual_text = true,
--   signs = true,
-- })
