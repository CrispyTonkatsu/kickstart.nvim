return { -- Highlight, edit, and navigate code
  'nvim-treesitter/nvim-treesitter',
  branch = 'main',
  lazy = false,
  build = ':TSUpdate',
  config = function()
    local languages = {
      'bash',
      'c',
      'diff',
      'html',
      'lua',
      'luadoc',
      'markdown',
      'markdown_inline',
      'query',
      'vim',
      'vimdoc',
      'wgsl',
      'gdscript',
    }

    require('nvim-treesitter').install(languages)

    vim.filetype.add { extension = { wgsl = 'wgsl' } }
    vim.treesitter.language.register('wgsl', 'wgsl')

    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'wgsl',
      callback = function()
        pcall(vim.treesitter.start)
      end,
    })

    vim.api.nvim_create_autocmd('FileType', {
      pattern = 'gdscript',
      callback = function()
        pcall(vim.treesitter.start)
      end,
    })
  end,
}
