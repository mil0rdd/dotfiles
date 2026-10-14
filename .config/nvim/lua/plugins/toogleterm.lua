return {
  "akinsho/toggleterm.nvim",
  version = "*",
  config = function()
    require("toggleterm").setup({
      direction = "float",
      close_on_exit = false,
    })

    vim.api.nvim_create_user_command("Run", function()
      local Terminal = require("toggleterm.terminal").Terminal
      local root = vim.fs.root(0, { "Cargo.toml" })

      if not root then
        vim.notify("No Cargo.toml found", vim.log.levels.ERROR)
        return
      end

      local term = Terminal:new({
        cmd = "cargo run",
        dir = root,
        direction = "float",
        close_on_exit = false,
      })

      term:toggle()
    end, {})
  end,
}

