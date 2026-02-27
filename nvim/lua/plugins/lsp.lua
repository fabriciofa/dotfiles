return {
  {
    "mason-org/mason.nvim",
    opts = {}
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = { "lua_ls" }
    },
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      vim.diagnostic.config({
        virtual_text = true,
        -- virtual_lines = true,
        signs = true,
        underline = true,
        update_in_insert = false,
      })

      vim.lsp.inlay_hint.enable(true)

      vim.lsp.config("lua_ls", {})
      vim.lsp.enable({ "lua_ls" })
    end,
  },
}
