return {
  'folke/tokyonight.nvim',
  lazy = false,
  priority = 1000,
  opts = {},
  config = function()
    require('tokyonight').setup {
      transparent = true,
      day_brightness = 0.5
    }
  end,
}
