return {
  'mason-org/mason-lspconfig.nvim',
  commit = '67029ccdac1ef8941e13b826417bc0ffac24cc86',
  opts = {
    ensure_installed = {
      -- Lua
      'stylua',
      'lua_ls',

      -- Rust
      'rust_analyzer',

      -- Go
      'gopls',

      -- python
      'basedpyright',

      -- C
      'clangd',

      -- TypeScript / JavaScript
      'tsc',
      'eslint',
    },
    automatic_enable = { exclude = { 'vtsls' } },
  },
  dependencies = {
    { 'mason-org/mason.nvim', version = '2.3.1', opts = {} },
    { 'neovim/nvim-lspconfig', version = '2.11.0' },
  },
  config = function(_, opts)
    -- TypeScript 7 ships the native language server as tsc. The pinned
    -- nvim-lspconfig only has tsgo, so reuse its TypeScript project detection.
    local tsgo = vim.lsp.config.tsgo
    vim.lsp.config('tsc', {
      cmd = { 'tsc', '--lsp', '--stdio' },
      filetypes = tsgo.filetypes,
      root_dir = tsgo.root_dir,
    })

    require('mason-lspconfig').setup(opts)

    -- Install formatters that aren't managed by mason-lspconfig.
    local registry = require('mason-registry')
    registry.refresh(vim.schedule_wrap(function(ok)
      if not ok then
        return
      end

      for _, tool in ipairs({ 'ruff', 'clang-format', 'gdtoolkit', 'prettierd' }) do
        if not registry.is_installed(tool) then
          print('Mason: installing ' .. tool .. '...')
          registry.get_package(tool):install()
        end
      end
    end))
  end,
  init = function()
    vim.keymap.set('n', '<leader>r', vim.lsp.buf.rename, { noremap = true })

    -- turn on clippy for rust
    vim.lsp.config('rust_analyzer', {
      settings = {
        ['rust-analyzer'] = {
          check = { command = 'clippy' },
        },
      },
    })

    -- Prefer Xcode's toolchain so SourceKit can resolve Xcode/macros consistently.
    local xcode_developer_dir = '/Applications/Xcode.app/Contents/Developer'
    vim.lsp.config('sourcekit', {
      cmd = { 'xcrun', 'sourcekit-lsp' },
      cmd_env = { DEVELOPER_DIR = xcode_developer_dir },
      filetypes = { 'swift' },
    })
    vim.lsp.enable('sourcekit')

    local gdscript_port = 6005
    -- local godot_pipe = '/tmp/godot.pipe'
    local godot_group = vim.api.nvim_create_augroup('GodotLsp', { clear = true })

    vim.api.nvim_create_autocmd('FileType', {
      group = godot_group,
      pattern = 'gdscript',
      callback = function(ev)
        local root = vim.fs.dirname(vim.fs.find({ 'project.godot', '.git' }, {
          upward = true,
          path = vim.api.nvim_buf_get_name(ev.buf),
        })[1]) or vim.uv.cwd()

        vim.lsp.start({
          name = 'Godot',
          cmd = vim.lsp.rpc.connect('127.0.0.1', gdscript_port),
          root_dir = root,
          bufnr = ev.buf,
          -- on_attach = function()
          --   if vim.v.servername ~= godot_pipe then
          --     pcall(vim.fn.serverstart, godot_pipe)
          --   end
          -- end,
        })
      end,
    })

    -- configure lua to know about neovim vim types
    vim.lsp.config('lua_ls', {
      settings = {
        Lua = {
          runtime = {
            version = 'LuaJIT',
          },
          diagnostics = {
            globals = { 'vim' },
          },
          workspace = {
            library = vim.api.nvim_get_runtime_file('', true),
            checkThirdParty = false,
          },
          telemetry = { enable = false },
          hint = {
            enable = true,
          },
        },
      },
    })
  end,
}
