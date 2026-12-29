return {
  src = "https://github.com/stevearc/conform.nvim",
  name = "conform.nvim",
  version = vim.version.range("9.*"),
  data = {
    setup = function()
      local conform = require("conform")
      conform.setup({
        formatters_by_ft = {
          lua = { "stylua" },
          python = { "ruff_format" },
        },
      })
      vim.keymap.set({ "n", "x" }, "<leader>cf", function()
        conform.format({ async = true, lsp_format = "fallback" })
      end, { desc = "Code Format" })
    end,
  },
}
