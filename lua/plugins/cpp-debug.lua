return {
  {
    "mfussenegger/nvim-dap",
    opts = function()
      local dap = require("dap")

      -- C++ configuration
      dap.configurations.cpp = dap.configurations.cpp or {}

      table.insert(dap.configurations.cpp, 1, {
        name = "GCC: build and debug current file",
        type = "codelldb",
        request = "launch",

        program = function()
          vim.cmd("silent update")

          local src = vim.fn.expand("%:p")
          local exe = vim.fn.expand("%:p:r") .. ".exe"

          if vim.fn.executable("g++") == 0 then
            vim.notify("g++ not found on PATH", vim.log.levels.ERROR)
            return dap.ABORT
          end

          if vim.fn.filereadable(exe) == 1 and vim.fn.delete(exe) ~= 0 then
            vim.notify("Can't delete " .. exe, vim.log.levels.ERROR)
            return dap.ABORT
          end

          local result = vim.fn.system({
            "g++",
            "-g",
            "-O0",
            src,
            "-o",
            exe,
          })

          if vim.v.shell_error ~= 0 then
            vim.notify("Build failed:\n" .. result, vim.log.levels.ERROR)
            return dap.ABORT
          end

          vim.notify("Built " .. exe)
          return exe
        end,

        cwd = "${fileDirname}",
      })
    end,
  },

  {
    "rcarriga/nvim-dap-ui",
    opts = {
      layouts = {
        {
          elements = {
            { id = "scopes", size = 0.25 },
            { id = "breakpoints", size = 0.25 },
            { id = "stacks", size = 0.25 },
            { id = "watches", size = 0.25 },
          },
          size = 40,
          position = "left",
        },
        {
          elements = {
            { id = "repl", size = 0.3 },
            { id = "console", size = 0.7 },
          },
          size = 12,
          position = "bottom",
        },
      },
    },

    config = function(_, opts)
      local dap = require("dap")
      local dapui = require("dapui")

      dapui.setup(opts)

      -- Open before the debug session launches
      dap.listeners.before.launch.dapui_config = function()
        dapui.open({ reset = true })
      end

      dap.listeners.before.attach.dapui_config = function()
        dapui.open({ reset = true })
      end

      -- Keep the UI open after the program exits
    end,
  },
}
