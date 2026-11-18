
return {
  {
    "windwp/nvim-autopairs",
    event = "InsertEnter",
    opts = {
      check_ts = false,
      disable_filetype = { "TelescopePrompt", "vim" },
      enable_check_bracket_line = true,
      ignored_next_char = "[%w%.]",
    },
  },

  {
    "numToStr/Comment.nvim",
    event = "VeryLazy",
    opts = {},
  },

 
  {
    "nvim-lualine/lualine.nvim",
    event = "VeryLazy",
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    config = function()
      require("lualine").setup({
        options = {
          theme = "gruvbox",
          globalstatus = true,
          icons_enabled = true,
          component_separators = {
            left = "│",
            right = "│",
          },
          section_separators = {
            left = "",
            right = "",
          },
          disabled_filetypes = {
            statusline = { "dashboard", "alpha" },
          },
        },

        sections = {
          lualine_a = {
            {
              "mode",
              fmt = function(str)
                return str:upper()
              end,
            },
          },

          lualine_b = {
            "branch",
            {
              "diff",
              symbols = {
                added = " ",
                modified = " ",
                removed = " ",
              },
            },
          },

          lualine_c = {
            {
              "filename",
              path = 1,
              symbols = {
                modified = " ●",
                readonly = " ",
                unnamed = "[No Name]",
              },
            },
          },

          lualine_x = {
            {
              "diagnostics",
              sources = { "nvim_diagnostic" },
              symbols = {
                error = " ",
                warn = " ",
                info = " ",
                hint = "󰌵 ",
              },
            },
            "filetype",
            "encoding",
            "fileformat",
          },

          lualine_y = {
            "progress",
          },

          lualine_z = {
            "location",
          },
        },

        inactive_sections = {
          lualine_a = {},
          lualine_b = {},
          lualine_c = { "filename" },
          lualine_x = { "location" },
          lualine_y = {},
          lualine_z = {},
        },

        tabline = {},
        extensions = {
          "fugitive",
          "nvim-tree",
          "lazy",
        },
      })
    end,
  },
}
