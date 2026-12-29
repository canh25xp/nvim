return {
  src = "https://github.com/saghen/blink.cmp",
  name = "blink.cmp",
  -- A release tag is required to download the prebuilt fuzzy matcher
  version = vim.version.range("1.*"),
  data = {
    setup = function()
      require("blink.cmp").setup()
    end,
  },
}
