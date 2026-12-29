return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  branch = 'main',
  commit = '56b638318d46d81cc71976dc88fee8ebeb4a80f0',
  build = ':TSUpdate',
  config = function()
    local filetypes = { 'lua', 'typescript', 'tsx', 'python', 'c', 'rust', 'go', 'ruby', 'gdscript', 'swift' }

    require('nvim-treesitter').install(filetypes)

    vim.api.nvim_create_autocmd('FileType', {
      pattern = filetypes,
      callback = function() vim.treesitter.start() end,
    })
  end,
}
