return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  opts = {
    install_dir = vim.fn.stdpath("data") .. "/site",
    ensure_installed = {
      "lua",
      "json",
      "yaml",
      "dockerfile",
      "markdown",
      "vim",
      "nginx",
      "terraform",
      "hcl",
      "java",
      "properties",
      "python",
      "requirements",
      "gitignore",
      "git_config",
      "git_rebase",
      "gitattributes",
      "gitcommit"
    },
    auto_install = true,
    highlight = { enable = true },
  },
  config = function(_, opts)
    require("nvim-treesitter").setup(opts)
    require("nvim-treesitter").install(opts.ensure_installed)
    vim.filetype.add({
      pattern = {
        [".*%.nginx"] = "nginx",
      }
    })
    vim.api.nvim_create_autocmd("FileType", {
      pattern = opts.ensure_installed,
      callback = function()
        pcall(vim.treesitter.start)
      end,
    })
  end,
}
