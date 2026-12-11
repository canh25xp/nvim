-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

local map = vim.keymap.set

-- Use Ctrl+backslash for the terminal.
for _, mode in ipairs({ "n", "t" }) do
  pcall(vim.keymap.del, mode, "<C-/>")
  pcall(vim.keymap.del, mode, "<C-_>")
end

map("i", "jk", "<ESC>", { desc = "Escape insert mode" })
map("n", "J", "mzJ`z", { desc = "Join without moving cursor" })
map("n", "<leader>Q", function()
  local ns = vim.api.nvim_create_namespace("nvim.multicursor")
  vim.api.nvim_buf_clear_namespace(0, ns, 0, -1)
end, { desc = "Clear multicursors" })
map("n", "<leader>//", [[/\<<C-r><C-w>\><cr>]], { desc = "Search word under cursor", silent = true })
map("n", "<leader>/s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Substitute word under cursor" })
map("n", "<leader>rc", [[<cmd>%s/\r//g|nohlsearch<CR>]], { desc = "Remove carriage return (^M)" }) -- ^M is <C-v><C-M>
map("n", "<leader>rw", [[<cmd>%s/\s\+$//e|nohlsearch<CR>]], { desc = "Remove trailing whitespaces" })
map("n", "<leader>s.", "<cmd>GrepPatterns<cr>", { desc = "Saved grep patterns" })
map("n", "q;", "q:", { desc = "Command history" })
map("n", "<leader>qr", "<cmd>restart<cr>", { desc = "Restart neovim" })
map("n", "<leader>dd", "<cmd>detach<cr>", { desc = "Detach neovim" })

-- Yank, Paste and Delete
map("n", "<leader>Y", [["+Y]], { desc = "Yank to system clipboad" })
map("n", "<leader>P", [["+P]], { desc = "Paste from system clipboard" })
map("n", "<leader>p", [["+p]], { desc = "Paste from system clipboard" })
map("i", "<C-r><C-r>", [[<C-o>"+p]], { desc = "Paste form system clipboard" })
map("x", "<leader>p", [["_dP]], { desc = "Delete and Paste" })
map("n", "<leader>d", [["_d]], { desc = "Delete" })
map("n", "<leader>0", [["0p"]], { desc = "Paste last yank" })

-- Srolling
map("n", "<left>", "zh", { desc = "Scroll left" })
map("n", "<right>", "zl", { desc = "Scroll right" })
map("n", "<up>", "<C-y>", { desc = "Scroll up" })
map("n", "<down>", "<C-e>", { desc = "Scroll down" })

pcall(vim.keymap.del, "n", "<leader>|")
map("n", "<leader>\\", "<C-w>v", { desc = "Split Window Right" })

-- Buffer
map("n", "<tab>", "<cmd>e #<cr>", { desc = "Switch to Other Buffer" })

-- Lazy
pcall(vim.keymap.del, "n", "<leader>l")
map("n", "<leader>lz", "<cmd>Lazy<cr>", { desc = "Lazy" })
map("n", "<leader>le", "<cmd>LazyExtras<cr>", { desc = "Lazy" })

require("config.agents").setup()
