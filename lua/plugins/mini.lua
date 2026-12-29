return {
  src = "https://github.com/nvim-mini/mini.nvim",
  name = "mini.nvim",
  version = vim.version.range("0.*"),
  data = {
    setup = function()
      require("mini.ai").setup()
      require("mini.surround").setup()
      require("mini.pairs").setup()
    end,
  },
}
