local parsers = {
  "arduino",
  "bash",
  "bibtex",
  "c",
  "cmake",
  "cpp",
  "diff",
  "git_config",
  "git_rebase",
  "gitattributes",
  "gitcommit",
  "gitignore",
  "groovy",
  "html",
  "ini",
  "java",
  "javascript",
  "json",
  "json5",
  "kotlin",
  "lua",
  "luadoc",
  "make",
  "markdown",
  "markdown_inline",
  "powershell",
  "properties",
  "python",
  "query",
  "readline",
  "requirements",
  "scss",
  "ssh_config",
  "toml",
  "vim",
  "vimdoc",
  "xml",
  "yaml",
}

return {
  src = "https://github.com/nvim-treesitter/nvim-treesitter",
  name = "nvim-treesitter",
  version = "main",
  data = {
    setup = function()
      -- Installs missing parsers in the background
      require("nvim-treesitter").install(parsers)

      -- :TSUpdate after the plugin is updated, so parsers match the new queries
      vim.api.nvim_create_autocmd("PackChanged", {
        callback = function(ev)
          if ev.data.spec.name == "nvim-treesitter" and ev.data.kind == "update" then
            require("nvim-treesitter").update()
          end
        end,
      })

      vim.api.nvim_create_autocmd("FileType", {
        callback = function(ev)
          local lang = vim.treesitter.language.get_lang(ev.match) or ev.match
          if not vim.tbl_contains(parsers, lang) or not pcall(vim.treesitter.start, ev.buf, lang) then
            return
          end

          -- Folds, provided by Neovim
          vim.wo[0][0].foldexpr = "v:lua.vim.treesitter.foldexpr()"
          vim.wo[0][0].foldmethod = "expr"

          -- Indentation, provided by nvim-treesitter
          vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
        end,
      })
    end,
  },
}
