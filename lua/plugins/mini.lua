return {
  src = "https://github.com/nvim-mini/mini.nvim",
  name = "mini.nvim",
  version = vim.version.range("0.*"),
  data = {
    setup = function()
      require("mini.ai").setup({ n_lines = 500 })
      require("mini.surround").setup()
      require("mini.pairs").setup()
      require("mini.bufremove").setup()
      vim.keymap.set("n", "<leader>bd", MiniBufremove.delete, { desc = "Delete Current Buffer" })
      vim.keymap.set("n", "<leader>bw", MiniBufremove.wipeout, { desc = "Wipeout Current Buffer" })
    end,
  },
}
