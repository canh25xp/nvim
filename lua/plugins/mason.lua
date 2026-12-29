return {
  src = "https://github.com/mason-org/mason.nvim",
  name = "mason.nvim",
  version = vim.version.range("2.*"),
  data = {
    setup = function()
      require("mason").setup()
    end,
  },
}
