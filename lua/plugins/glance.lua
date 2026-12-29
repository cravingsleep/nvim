return {
  'dnlhc/glance.nvim',
  commit = '5a8eab1c1c48bfa19a33b556328a3c553138366e',
  cmd = 'Glance',
  opts = {
    detached = true,
    list = { position = 'left' },
    folds = { folded = false },
    hooks = {
      before_open = function(results, open, jump)
        if #results == 1 then
          jump(results[1])
        else
          open(results)
        end
      end,
    },
  },
  keys = {
    { 'gd', function() require('glance').actions.open('definitions') end, { noremap = true } },
    { 'gr', function() require('glance').actions.open('references') end, { noremap = true } },
    -- these are not glance controlled but they work with the LSP
    { 'gk', vim.diagnostic.open_float, { noremap = true } },
    { 'gK', vim.lsp.buf.hover, { noremap = true } },
  },
}
