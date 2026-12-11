local opts = { noremap = true, silent = true }

local on_attach = function()
  vim.keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)
  vim.keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)

  vim.keymap.set('n', 'gd', vim.lsp.buf.definition, opts)
  vim.keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)
  -- vim.keymap.set('n', 'gr', require('telescope.builtin').lsp_references, opts)
  vim.keymap.set('n', 'K', vim.lsp.buf.hover, opts)
end

local capabilities = require('cmp_nvim_lsp').default_capabilities(
  vim.lsp.protocol.make_client_capabilities()
)

capabilities.textDocument.completion.completionItem.snippetSupport = true
capabilities.textDocument.completion.completionItem.resolveSupport = {
  properties = { 'documentation', 'detail', 'additionalTextEdits' },
}

-- Common LSP setup
local function setup_lsp(name, config)
  config = vim.tbl_deep_extend('force', {
    on_attach = on_attach,
    capabilities = capabilities,
  }, config or {})

  vim.lsp.config(name, config)
  vim.lsp.enable(name)
end

-- C / C++
setup_lsp('clangd', {
  cmd = {
    'clangd',
    '--background-index',
    '--pch-storage=memory',
    '--all-scopes-completion',
    '--pretty',
    '--header-insertion=never',
    '-j=4',
    '--inlay-hints',
    '--header-insertion-decorators',
    '--function-arg-placeholders',
    '--completion-style=detailed',
  },
  filetypes = { 'c', 'cpp', 'objc', 'objcpp' },
})

-- Rust
setup_lsp('rust_analyzer', {
  settings = {
    ['rust-analyzer'] = {
      cargo = {
        allFeatures = true,
      },
      checkOnSave = true,
      check = {
        command = 'clippy',
      },
    },
  },
})

-- Go
setup_lsp('gopls')

-- Lua
setup_lsp('lua_ls', {
  settings = {
    Lua = {
      diagnostics = {
        globals = { 'vim' },
      },
      workspace = {
        library = vim.api.nvim_get_runtime_file('', true),
        checkThirdParty = false,
      },
    },
  },
})

-- Web
setup_lsp('html')
setup_lsp('cssls')
setup_lsp('ts_ls')

-- Zig
setup_lsp('zls')
