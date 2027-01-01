return {
  "CoreyKaylor/diffbandit.nvim",
  build = ":DiffBandit native install",
  cmd = { "DiffBandit", "DiffBanditLaunch" },
  keys = {
    { "<leader>gv", "<cmd>DiffBandit git<cr>", desc = "DiffBandit: all changes" },
    { "<leader>gV", "<cmd>DiffBandit current<cr>", desc = "DiffBandit: current file" },
    { "<leader>gC", "<cmd>DiffBandit commit<cr>", desc = "DiffBandit: commit panel" },
  },
  opts = {},
}
