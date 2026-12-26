return {
  "ajbucci/ipynb.nvim",
  dependencies = {
    "nvim-treesitter/nvim-treesitter",
    "neovim/nvim-lspconfig",
    -- "nvim-tree/nvim-web-devicons", -- optional, for language icons
    -- "folke/snacks.nvim", -- optional, for inline images
  },
  opts = {},
  config = function(_, opts)
    require("ipynb").setup(opts)

    -- Use the nearest .venv (Windows layout) for each notebook
    vim.api.nvim_create_autocmd("BufEnter", {
      pattern = "*.ipynb",
      callback = function(args)
        local venv = vim.fs.find(".venv", {
          upward = true,
          type = "directory",
          path = vim.fs.dirname(vim.fn.fnamemodify(args.file, ":p")),
        })[1]
        require("ipynb.config").get().kernel.python_path = venv and (venv .. "/Scripts/python.exe") or nil
      end,
    })
  end,
}
