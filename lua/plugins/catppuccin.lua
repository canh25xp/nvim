return {
  src = "https://github.com/catppuccin/nvim",
  name = "catppuccin",
  version = vim.version.range("2.*"),
  data = {
    setup = function()
      require("catppuccin").setup()
      vim.cmd.colorscheme("catppuccin-nvim")
    end,
  },
}
