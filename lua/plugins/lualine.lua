return {
  src = "https://github.com/nvim-lualine/lualine.nvim",
  name = "lualine.nvim",
  data = {
    setup = function()
      require("lualine").setup()
    end,
  },
}
