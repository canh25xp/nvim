local map = vim.keymap.set
map("n", "<leader>cs", "<cmd>so<CR>", { buf = 0, desc = "Source current file" })
map("v", "<leader>cs", "<cmd>'<,'>lua<CR>", { buf = 0, desc = "Source current selection" })
