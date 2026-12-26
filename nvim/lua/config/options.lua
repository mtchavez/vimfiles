-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Prioritize current working directory over LSP for root detection
vim.g.root_spec = { "cwd", { ".git", "lua" }, "lsp" }

-- Ignore Zig cache and build directories
vim.opt.wildignore:append({ "zig-cache/*", "zig-out/*" })
