return {
  'nvim-java/nvim-java',
  lazy = true,
  ft = { 'java' }, 
  config = function()
    require('java').setup()
    vim.lsp.enable('jdtls')
  end,
}
