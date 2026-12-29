return {
  src = "https://github.com/lewis6991/gitsigns.nvim",
  name = "gitsigns.nvim",
  version = vim.version.range("2.*"),
  data = {
    setup = function()
      require("gitsigns").setup()
    end,
  },
}
