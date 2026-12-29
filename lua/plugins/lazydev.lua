return {
  src = "https://github.com/folke/lazydev.nvim",
  name = "lazydev.nvim",
  version = vim.version.range("1.*"),
  data = {
    setup = function()
      require("lazydev").setup()
    end,
  },
}
