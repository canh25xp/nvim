return {
  src = "https://github.com/folke/persistence.nvim",
  name = "persistence.nvim",
  version = vim.version.range("3.*"),
  data = {
    setup = function()
      require("persistence").setup()
    end,
  },
}
