return {
  {
    "nvim-treesitter/nvim-treesitter",
    ft = { "c" },
    build = ":TSUpdate",
    opts = {
      ensure_installed = { "c" },
      highlight = {
        enable = true,
      },
    },
  },

  {
    "neovim/nvim-lspconfig",
    ft = { "c" },
    config = function()
      vim.lsp.config("clangd", {
        cmd = { "clangd" },
      })

      vim.lsp.enable("clangd")
    end,
  },
}

