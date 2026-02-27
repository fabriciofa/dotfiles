return {
  'akinsho/bufferline.nvim',
  version = "*",
  opts = {
    options = {
      separator_style = "slant",
      themable = true,
      offsets = {
        {
          filetype = "NvimTree",
          text = "File Explorer",
          text_align = "left",
          highlight = "Directory",
          separator = true,
        }
      },
    },
  }
}

