
return {
  -- VS Code-style directory tree.
  {
    "nvim-tree/nvim-tree.lua",
    version = "*",
    lazy = false,
    dependencies = {
      "nvim-tree/nvim-web-devicons",
    },
    opts = {
      hijack_cursor = true,
      sync_root_with_cwd = true,
      respect_buf_cwd = true,
      view = {
        width = 32,
        side = "left",
      },
      renderer = {
        group_empty = true,
        icons = {
          show = {
            file = true,
            folder = true,
            folder_arrow = true,
            git = true,
          },
        },
      },
      filters = {
        dotfiles = false,
      },
      actions = {
        open_file = {
          quit_on_open = false,
        },
      },
    },
  },

  -- Tabs for open buffers.
  {
    "romgrk/barbar.nvim",
    dependencies = {
      "lewis6991/gitsigns.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    init = function()
      vim.g.barbar_auto_setup = false
    end,
    opts = {
      animation = true,
      auto_hide = false,
      clickable = true,
      tabpages = true,
      icons = {
        buffer_index = false,
        buffer_number = false,
        button = "",
        diagnostics = {
          [vim.diagnostic.severity.ERROR] = { enabled = true, icon = "●" },
          [vim.diagnostic.severity.WARN] = { enabled = true, icon = "●" },
        },
        filetype = {
          enabled = true,
        },
        separator = { left = "▎", right = "" },
        modified = { button = "●" },
        pinned = { button = "", filename = true },
      },
    },
  },

  -- Welcome dashboard.
  {
    "goolord/alpha-nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local alpha = require("alpha")
      local dashboard = require("alpha.themes.dashboard")

      dashboard.section.header.val = {
   [[	   ___           ___           ___                                      ___     ]],
   [[     /  /\         /  /\         /  /\          ___            ___        /  /\    ]],
   [[    /  /::|       /  /::\       /  /::\        /  /\          /__/\      /  /::|   ]],
   [[   /  /:|:|      /  /:/\:\     /  /:/\:\      /  /:/          \__\:\    /  /:|:|   ]],
   [[  /  /:/|:|__   /  /::\ \:\   /  /:/  \:\    /  /:/           /  /::\  /  /:/|:|__ ]],
   [[ /__/:/ |:| /\ /__/:/\:\ \:\ /__/:/ \__\:\  /__/:/  ___    __/  /:/\/ /__/:/_|::::\]],
   [[ \__\/  |:|/:/ \  \:\ \:\_\/ \  \:\ /  /:/  |  |:| /  /\  /__/\/:/~~  \__\/  /~~/:/]],
   [[     |  |:/:/   \  \:\ \:\    \  \:\  /:/   |  |:|/  /:/  \  \::/           /  /:/ ]],
   [[     |__|::/     \  \:\_\/     \  \:\/:/    |__|:|__/:/    \  \:\          /  /:/  ]],
   [[     /__/:/       \  \:\        \  \::/      \__\::::/      \__\/         /__/:/   ]],
   [[     \__\/         \__\/         \__\/           ~~~~                     \__\/    ]],
      }

      dashboard.section.buttons.val = {
        dashboard.button("f", "󰈞 Find file", "<cmd>Telescope find_files<CR>"),
        dashboard.button("r", "󰄉 Recent files", "<cmd>Telescope oldfiles<CR>"),
        dashboard.button("n", "󰝒 New file", "<cmd>ene <BAR> startinsert<CR>"),
        dashboard.button("g", " Find text", "<cmd>Telescope live_grep<CR>"),
        dashboard.button("c", " Configuration", "<cmd>edit $MYVIMRC<CR>"),
        dashboard.button("q", " Quit", "<cmd>qa<CR>"),
      }

      dashboard.section.footer.val = "Ready to build something."

      alpha.setup(dashboard.config)
    end,
  },

  -- File search for the dashboard and everyday navigation.
  {
    "nvim-telescope/telescope.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
    },
    cmd = "Telescope",
    keys = {
      { "<leader>ff", "<cmd>Telescope find_files<CR>", desc = "Find files" },
      { "<leader>fg", "<cmd>Telescope live_grep<CR>", desc = "Search text" },
      { "<leader>fr", "<cmd>Telescope oldfiles<CR>", desc = "Recent files" },
    },
    opts = {},
  },
}

