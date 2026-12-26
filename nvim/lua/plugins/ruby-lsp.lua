-- Version of rubocop locked in <root>/Gemfile.lock as { major, minor }, or nil.
local function locked_rubocop(root)
  local lock = root .. "/Gemfile.lock"
  if vim.fn.filereadable(lock) ~= 1 then
    return nil
  end
  local major, minor = table.concat(vim.fn.readfile(lock), "\n"):match("\n%s+rubocop %((%d+)%.(%d+)")
  return major and { tonumber(major), tonumber(minor) } or nil
end

-- `rubocop --lsp` exists from 1.53.
local function supports_lsp(v)
  return v[1] > 1 or v[2] >= 53
end

return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        ruby_lsp = {
          mason = false,
          cmd = { vim.fn.expand("~/.asdf/shims/ruby-lsp") },
        },
        rubocop = {
          -- Match the project's locked rubocop so its .rubocop.yml parses. Skip projects
          -- locked below 1.53 (no --lsp); ruby-lsp already lints those via the bundle.
          root_dir = function(bufnr, on_dir)
            local root = vim.fs.root(bufnr, { "Gemfile", ".git" })
            local v = root and locked_rubocop(root)
            if root and not (v and not supports_lsp(v)) then
              on_dir(root)
            end
          end,
          cmd = function(dispatchers, config)
            local cmd = locked_rubocop(config.root_dir) and { "bundle", "exec", "rubocop", "--lsp" }
              or { "rubocop", "--lsp" }
            return vim.lsp.rpc.start(cmd, dispatchers, { cwd = config.root_dir })
          end,
        },
      },
    },
  },
}
