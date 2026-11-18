
return {
  {
    "nvim-java/nvim-java",
    ft = "java",

    dependencies = {
      {
        "JavaHello/spring-boot.nvim",
        version = "218c0c26c14d99feca778e4d13f5ec3e8b1b60f0",
      },
      "MunifTanjim/nui.nvim",
      "mfussenegger/nvim-dap",
    },

    config = function()
      -- Find system Java
      local java_bin = vim.fn.exepath("java")
      local java_home = vim.env.JAVA_HOME

      if not java_home or java_home == "" then
        java_home = vim.fn.fnamemodify(
          vim.fn.resolve(java_bin),
          ":h:h"
        )
      end

      if java_bin == "" or vim.fn.executable(java_bin) ~= 1 then
        vim.notify(
          "OpenJDK 25 not found!",
          vim.log.levels.ERROR
        )
        return
      end

      -- Configure nvim-java
      require("java").setup({
        jdk = {
          path = java_home,
          auto_install = false,
        },
      })

      -- Configure JDTLS to use Java 25
      vim.lsp.config("jdtls", {
        settings = {
          java = {
            configuration = {
              runtimes = {
                {
                  name = "JavaSE-25",
                  path = java_home,
                  default = true,
                },
              },
            },
          },
        },
      })

      vim.lsp.enable("jdtls")
    end,
  },
}

