vim.api.nvim_create_autocmd('FileType', {
  pattern = { 'dts', 'dtsi', 'overlay' },

  callback = function()
    vim.opt_local.tabstop = 4
    vim.opt_local.softtabstop = 4
    vim.opt_local.shiftwidth = 4
    vim.opt_local.expandtab = false

    vim.notify 'in dts file settings'
  end,
})
