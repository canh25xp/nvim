return {
  src = "https://github.com/catppuccin/nvim",
  name = "catppuccin",
  version = vim.version.range("2.*"),
  data = {
    setup = function()
      local cat = require("catppuccin")
      cat.setup({
        compile_path = vim.fn.stdpath("config") .. "/.catppuccin",
        transparent_background = true,
        term_colors = true,
        lsp_styles = {
          underlines = {
            errors = { "undercurl" },
            hints = { "undercurl" },
            warnings = { "undercurl" },
            information = { "undercurl" },
          },
        },
        integrations = { mason = true },
      })
      vim.cmd.colorscheme("catppuccin-mocha")

      local function reload()
        cat.compile()
        vim.cmd.colorscheme(vim.g.colors_name)
      end

      vim.keymap.set("n", "<leader>ut", function()
        cat.options.transparent_background = not cat.options.transparent_background
        reload()
      end, { desc = "Toggle Transparency" })

      vim.keymap.set("n", "<leader>up", function()
        cat.options.transparent_background = false
        cat.options.color_overrides = {
          mocha = {
            text = "#F4CDE9",
            subtext1 = "#DEBAD4",
            subtext0 = "#C8A6BE",
            overlay2 = "#B293A8",
            overlay1 = "#9C7F92",
            overlay0 = "#866C7D",
            surface2 = "#705867",
            surface1 = "#5A4551",
            surface0 = "#44313B",
            base = "#352939",
            mantle = "#211924",
            crust = "#1a1016",
          },
        }
        reload()
      end, { desc = "Pink Palette" })
    end,
  },
}
