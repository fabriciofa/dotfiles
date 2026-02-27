local shared = require("config.shared")
return {
  'nvim-lualine/lualine.nvim',
  opts = {
    options = {
      theme = shared.colorscheme,
      globalstatus = true,
    },
  }
}
