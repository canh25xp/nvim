return {
  src = "https://github.com/akinsho/bufferline.nvim",
  name = "bufferline.nvim",
  version = vim.version.range("4.*"),
  data = {
    setup = function()
      require("bufferline").setup()
    end,
  },
}
