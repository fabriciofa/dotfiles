return {
  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      integrations = {
        nvimtree = true,
        noice = true,
        cmp = true,
        mason = true,
        telescope = true,
        treesitter_context = true,
        which_key = true
      },
    }
  }
}
