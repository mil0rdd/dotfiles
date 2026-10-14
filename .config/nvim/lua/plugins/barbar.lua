return {
  "romgrk/barbar.nvim",

  dependencies = {
    "nvim-tree/nvim-web-devicons",
  },

  init = function()
    vim.g.barbar_auto_setup = false
  end,

  opts = {
    animation = true,
    auto_hide = false,
    tabpages = true,
    clickable = true,
    icons = {
      buffer_index = true,
      filetype = {
        enabled = true,
      },
      separator = {
        left = "▎",
        right = "",
      },
    },
  },

  keys = {
    { "<Tab>", "<cmd>BufferNext<cr>", desc = "Next buffer" },
    { "<S-Tab>", "<cmd>BufferPrevious<cr>", desc = "Previous buffer" },

    { "<leader>x", "<cmd>BufferClose<cr>", desc = "Close buffer" },

    { "<leader>bp", "<cmd>BufferPin<cr>", desc = "Pin buffer" },
  },
}

