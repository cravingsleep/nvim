return {
  'folke/flash.nvim',
  commit = '5f0f270fdc7c5b0c21d903ee85b9cb06f2ac636a',
  event = 'VeryLazy',
  opts = {
    modes = {
      search = { enabled = true },
      char = {
        enabled = true,
        -- disable f,t from jumping to the next search and resort to normal vim behaviour
        char_actions = function()
          return {
            [';'] = 'next',
            [','] = 'prev',
          }
        end,
      },
      remote = { enabled = false },
    },
  },
  keys = {
    { 's', mode = { 'n', 'x', 'o' }, function() require('flash').jump() end },
    { '<C-S>', mode = { 'n', 'x', 'o' }, function() require('flash').treesitter() end },
    { 'R', mode = { 'o', 'x' }, function() require('flash').treesitter_search() end },
  },
}
