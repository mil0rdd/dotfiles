
return {
  {
    "mfussenegger/nvim-dap",
    dependencies = {
      "rcarriga/nvim-dap-ui",
      "nvim-neotest/nvim-nio",
      "theHamsta/nvim-dap-virtual-text",
    },
    config = function()
      local dap = require("dap")
      local dapui = require("dapui")

      dapui.setup()

      require("nvim-dap-virtual-text").setup({
        enabled = true,
        enabled_commands = true,
        highlight_changed_variables = true,
        show_stop_reason = true,
      })

      dap.listeners.after.event_initialized["dapui_config"] =
        function()
          dapui.open()
        end

      dap.listeners.before.event_terminated["dapui_config"] =
        function()
          dapui.close()
        end

      dap.listeners.before.event_exited["dapui_config"] =
        function()
          dapui.close()
        end

      -- Use Neovim's sign column for breakpoints and the current line.
      vim.fn.sign_define("DapBreakpoint", {
        text = "●",
        texthl = "DiagnosticError",
        linehl = "",
        numhl = "",
      })

      vim.fn.sign_define("DapStopped", {
        text = "▶",
        texthl = "DiagnosticWarn",
        linehl = "Visual",
        numhl = "",
      })
    end,
  },
}

