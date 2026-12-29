return {
  src = "https://github.com/nvim-treesitter/nvim-treesitter",
  name = "nvim-treesitter",
  version = "main",
  data = {
    setup = function()
      -- Installs missing parsers in the background
      require("nvim-treesitter").install({ "bash", "c", "lua", "markdown", "markdown_inline", "python", "vim", "vimdoc" })

      vim.api.nvim_create_autocmd("FileType", {
        callback = function()
          -- Does nothing for filetypes without a parser
          pcall(vim.treesitter.start)
        end,
      })
    end,
  },
}
