return {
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

