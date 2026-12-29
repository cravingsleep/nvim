return {
  'stevearc/conform.nvim',
  commit = 'd016443b1275c990cb7b278777e1129ee403191f',
  event = { 'BufWritePre' },
  cmd = { 'ConformInfo' },
  keys = {
    {
      '<leader>f',
      function() require('conform').format({ async = true }) end,
    },
  },
  opts = {
    formatters_by_ft = {
      typescript = { 'prettierd', 'eslint_d' },
      typescriptreact = { 'prettierd', 'eslint_d' },
      javascript = { 'prettierd', 'eslint_d' },
      lua = { 'stylua' },
      gdscript = { 'gdformat' },
      go = { 'gofmt' },
      rust = { 'rustfmt' },
      -- python = { 'ruff' },
    },
    formatters = {
      eslint_d = {
        cwd = function(_, ctx)
          return vim.fs.root(ctx.dirname, {
            'eslint.config.js',
            'eslint.config.mjs',
            'eslint.config.cjs',
            'eslint.config.ts',
            'eslint.config.mts',
            'eslint.config.cts',
          })
        end,
        require_cwd = true,
      },
    },
    default_format_opts = {
      lsp_format = 'fallback',
    },
    format_on_save = { timeout_ms = 500 },
  },
  -- init = function()
  --   -- If you want the formatexpr, here is the place to set it
  --   vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
  -- end,
}
