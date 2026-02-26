local shared = require("config.shared")
return {
  'nvim-lualine/lualine.nvim',
  opts = {
    theme = shared.colorscheme
  }
}
