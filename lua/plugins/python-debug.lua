return {
  {
    "mfussenegger/nvim-dap-python",
    dependencies = { "mfussenegger/nvim-dap" },
    ft = "python",
    config = function()
      local dap = require("dap")

      require("dap-python").setup(
        vim.fn.expand("~/.virtualenvs/debugpy/Scripts/python.exe"),
        { console = "internalConsole" }
      )

      -- stop Windows opening a separate window for the debug adapter
      local original = dap.adapters.python
      local function no_window(cb, config)
        original(function(adapter)
          adapter.options = vim.tbl_extend("force", adapter.options or {}, { detached = false })
          cb(adapter)
        end, config)
      end

      dap.adapters.python = no_window
      dap.adapters.debugpy = no_window
    end,
  },
}
