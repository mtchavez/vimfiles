return {
  "ibhagwan/fzf-lua",
  opts = function(_, opts)
    local actions = require("fzf-lua").actions

    opts = opts or {}

    opts.actions = vim.tbl_deep_extend("force", opts.actions or {}, {
      files = {
        true,
        ["ctrl-x"] = actions.file_split,
        ["ctrl-v"] = actions.file_vsplit,
        ["ctrl-t"] = actions.file_tabedit,
      },
    })

    opts.keymap = vim.tbl_deep_extend("force", opts.keymap or {}, {
      fzf = {
        true,
        ["ctrl-x"] = false,
      },
    })

    opts.winopts = vim.tbl_deep_extend("force", opts.winopts or {}, {
      height = 0.9,
      width = 0.9,
    })

    opts.files = vim.tbl_deep_extend("force", opts.files or {}, {
      fd_opts = "--color=never --type f --follow"
        .. " --exclude .git --exclude .zig-cache --exclude zig-cache --exclude zig-out"
        .. " --exclude '*.o' --exclude '*.a' --exclude '*.so' --exclude '*.dylib'",
    })

    opts.grep = vim.tbl_deep_extend("force", opts.grep or {}, {
      rg_opts = "--column --line-number --no-heading --color=always --smart-case --max-columns=4096"
        .. " -g '!.zig-cache/' -g '!zig-cache/' -g '!zig-out/' -g '!*.o' -g '!*.a' -g '!*.so' -g '!*.dylib'",
    })

    return opts
  end,

  keys = {
    { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Find Files" },
    { "<leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "Live Grep" },
    { "<leader>fb", "<cmd>FzfLua buffers<cr>", desc = "Buffers" },
    { "<leader>fh", "<cmd>FzfLua helptags<cr>", desc = "Help Tags" },
  },
}
