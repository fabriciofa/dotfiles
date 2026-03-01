return {
  'akinsho/bufferline.nvim',
  version = "*",
  after = "catppuccin",
  config = function()
    require("bufferline").setup({
      highlights = require("catppuccin.special.bufferline").get_theme(),
      options = {
        themable = true,
        offsets = {
          {
            filetype = "NvimTree",
            text = "File Explorer",
            text_align = "left",
            highlight = "Directory",
          }
        },
      },
    })
  end
}
