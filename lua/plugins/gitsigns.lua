return {
  'lewis6991/gitsigns.nvim',
  commit = 'af9d944f1975414b5642cc189fb80af65f04d547',
  opts = {
    on_attach = function(bufnr)
      local gitsigns = require('gitsigns')

      vim.keymap.set('n', '<leader>hd', gitsigns.diffthis, { buffer = bufnr })
      vim.keymap.set('n', ']c', function() gitsigns.nav_hunk('next') end, { buffer = bufnr })
      vim.keymap.set('n', '[c', function() gitsigns.nav_hunk('prev') end, { buffer = bufnr })
    end,
  },
}
