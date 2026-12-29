return {
  src = "https://github.com/christoomey/vim-tmux-navigator",
  name = "vim-tmux-navigator",
  data = {
    setup = function()
      vim.g.tmux_navigator_no_mappings = 1
      vim.g.tmux_navigator_disable_when_zoomed = 0
      vim.g.tmux_navigator_preserve_zoom = 1
      vim.g.tmux_navigator_no_wrap = 0
      if vim.g.is_windows then
        return
      end
      vim.keymap.set("n", "<c-h>", "<cmd>TmuxNavigateLeft<cr>")
      vim.keymap.set("n", "<c-j>", "<cmd>TmuxNavigateDown<cr>")
      vim.keymap.set("n", "<c-k>", "<cmd>TmuxNavigateUp<cr>")
      vim.keymap.set("n", "<c-l>", "<cmd>TmuxNavigateRight<cr>")
    end,
  },
}
