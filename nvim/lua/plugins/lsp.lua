return {
  {
    "mason-org/mason.nvim",
    opts = {}
  },
  {
    "mason-org/mason-lspconfig.nvim",
    opts = {
      ensure_installed = { "lua_ls", "bashls", "docker_language_server", "ansiblels" }
    },
  },
  {
    "neovim/nvim-lspconfig",
    config = function()
      local capabilities = require("cmp_nvim_lsp").default_capabilities()

      vim.diagnostic.config({
        virtual_text = true,
        -- virtual_lines = true,
        signs = true,
        underline = true,
        update_in_insert = false,
      })

      vim.lsp.inlay_hint.enable(true)

      vim.lsp.config("lua_ls", { capabilities = capabilities })
      vim.lsp.config("bashls", { capabilities = capabilities })
			vim.lsp.config("docker-language-server", {
				capabilities = capabilities,
				filetypes = {
					"dockerfile",
					"yaml.docker-compose",
				},
			})

      vim.lsp.enable({ "lua_ls", "bashls", "docker_language_server"})
    end,
  },
}
