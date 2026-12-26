return {
  -- Treesitter support for GLSL syntax highlighting
  {
    "nvim-treesitter/nvim-treesitter",
    opts = function(_, opts)
      opts.ensure_installed = opts.ensure_installed or {}
      vim.list_extend(opts.ensure_installed, { "glsl" })
    end,
  },

  -- Configure blink.cmp to exclude glsl_analyzer
  {
    "saghen/blink.cmp",
    optional = true,
    opts = {
      sources = {
        per_filetype = {
          glsl = { "buffer", "snippets" },
          vert = { "buffer", "snippets" },
          tesc = { "buffer", "snippets" },
          tese = { "buffer", "snippets" },
          frag = { "buffer", "snippets" },
          geom = { "buffer", "snippets" },
          comp = { "buffer", "snippets" },
        },
      },
    },
  },

  -- LSP configuration for GLSL (diagnostics only, no completion)
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        glsl_analyzer = {
          filetypes = {
            "glsl",
            "vert",
            "tesc",
            "tese",
            "frag",
            "geom",
            "comp",
          },
          capabilities = {
            textDocument = {
              completion = {
                completionItem = {
                  snippetSupport = false,
                },
              },
            },
          },
        },
      },
    },
  },

  -- vim-glsl for enhanced GLSL syntax detection and file type recognition
  {
    "stykhomyrov/vim-glsl",
    ft = {
      "glsl",
      "vert",
      "tesc",
      "tese",
      "frag",
      "geom",
      "comp",
    },
    init = function()
      vim.filetype.add({
        extension = {
          vs = "glsl",
          fs = "glsl",
        },
      })
    end,
  },
}
