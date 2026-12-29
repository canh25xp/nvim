return {
  src = "https://github.com/folke/persistence.nvim",
  name = "persistence.nvim",
  version = vim.version.range("3.*"),
  data = {
    setup = function()
      require("persistence").setup()
      -- stylua: ignore start
      vim.keymap.set("n", "<leader>qr", function() require("persistence").load() end, { desc = "Restore Session" })
      vim.keymap.set("n", "<leader>ql", function() require("persistence").load({ last = true }) end, { desc = "Restore Last Session" })
      vim.keymap.set("n", "<leader>qR", function() require("persistence").select() end, { desc = "Select Session to Reload" })
      vim.keymap.set("n", "<leader>qd", function() require("persistence").stop() end, { desc = "Don't Save Current Session" })
      -- stylua: ignore end
    end,
  },
}
