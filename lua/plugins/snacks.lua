local function setup_terminal_exit_keymap(buf)
  local terminal = vim.b[buf].snacks_terminal
  local cmd = terminal and terminal.cmd

  if type(cmd) == "table" then
    cmd = cmd[1]
  end

  if type(cmd) == "string" then
    cmd = vim.fn.fnamemodify(cmd, ":t")
  end

  -- Only map for shell terminals (no explicit command), not tool UIs like lazygit/btm/yazi.
  if cmd ~= nil then
    return
  end

  vim.keymap.set("t", "jk", "<C-\\><C-n>", { buffer = buf, desc = "Exit Terminal Mode", silent = true })
  vim.keymap.set("t", "<C-h>", [[<cmd>wincmd h<cr>]], { buffer = buf, desc = "Focus left" })
  vim.keymap.set("t", "<C-l>", [[<cmd>wincmd l<cr>]], { buffer = buf, desc = "Focus right" })
  vim.keymap.set("t", "<C-j>", [[<cmd>wincmd j<cr>]], { buffer = buf, desc = "Focus lower" })
  vim.keymap.set("t", "<C-k>", [[<cmd>wincmd k<cr>]], { buffer = buf, desc = "Focus upper" })
end

local function send_line_to_terminal()
  -- get the first snacks terminal
  local terms = Snacks.terminal.list()
  if #terms == 0 then
    print("No terminal open")
    return
  end

  local term = terms[1]
  local chan = vim.b[term.buf].terminal_job_id

  local line = vim.api.nvim_get_current_line()

  vim.fn.chansend(chan, line .. "\n")
end

local function keys()
  local map = vim.keymap.set

  -- stylua: ignore start
  -- Top Pickers & Explorer
  map("n", "<leader><space>", function() Snacks.picker.smart() end, { desc = "Smart Find Files" })
  map("n", "<leader>,", function() Snacks.picker.buffers() end, { desc = "Buffers" })
  map("n", "<leader>/", function() Snacks.picker.grep() end, { desc = "Grep" })
  map("n", "<leader>:", function() Snacks.picker.command_history() end, { desc = "Command History" })
  map("n", "<leader>e", function() Snacks.explorer() end, { desc = "File Explorer" })
  map("n", "<leader>n", function() Snacks.notifier.show_history() end, { desc = "Notification History" })
  -- Find
  map("n", "<leader>fb", function() Snacks.picker.buffers() end, { desc = "Buffers" })
  map("n", "<leader>fc", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") }) end, { desc = "Find Config File" })
  map("n", "<leader>ff", function() Snacks.picker.files() end, { desc = "Find Files" })
  map("n", "<leader>fg", function() Snacks.picker.git_files() end, { desc = "Find Git Files" })
  map("n", "<leader>fp", function() Snacks.picker.projects() end, { desc = "Projects" })
  map("n", "<leader>fr", function() Snacks.picker.recent() end, { desc = "Recent" })
  -- Git
  map("n", "<leader>gb", function() Snacks.picker.git_branches() end, { desc = "Git Branches" })
  map("n", "<leader>gl", function() Snacks.picker.git_log() end, { desc = "Git Log" })
  map("n", "<leader>gL", function() Snacks.picker.git_log_line() end, { desc = "Git Log Line" })
  map("n", "<leader>gs", function() Snacks.picker.git_status() end, { desc = "Git Status" })
  map("n", "<leader>gS", function() Snacks.picker.git_stash() end, { desc = "Git Stash" })
  map("n", "<leader>gd", function() Snacks.picker.git_diff() end, { desc = "Git Diff (Hunks)" })
  map("n", "<leader>gf", function() Snacks.picker.git_log_file() end, { desc = "Git Log File" })
  -- GitHub
  map("n", "<leader>gi", function() Snacks.picker.gh_issue() end, { desc = "GitHub Issues (open)" })
  map("n", "<leader>gI", function() Snacks.picker.gh_issue({ state = "all" }) end, { desc = "GitHub Issues (all)" })
  map("n", "<leader>gp", function() Snacks.picker.gh_pr() end, { desc = "GitHub Pull Requests (open)" })
  map("n", "<leader>gP", function() Snacks.picker.gh_pr({ state = "all" }) end, { desc = "GitHub Pull Requests (all)" })
  -- Search
  map("n", "<leader>sb", function() Snacks.picker.lines() end, { desc = "Buffer Lines" })
  map("n", "<leader>sB", function() Snacks.picker.grep_buffers() end, { desc = "Grep Open Buffers" })
  map("n", "<leader>sg", function() Snacks.picker.grep() end, { desc = "Grep" })
  map({ "n", "x" }, "<leader>sw", function() Snacks.picker.grep_word() end, { desc = "Visual selection or word" })
  map("n", '<leader>s"', function() Snacks.picker.registers() end, { desc = "Registers" })
  map("n", "<leader>s/", function() Snacks.picker.search_history() end, { desc = "Search History" })
  map("n", "<leader>sa", function() Snacks.picker.autocmds() end, { desc = "Autocmds" })
  map("n", "<leader>sc", function() Snacks.picker.command_history() end, { desc = "Command History" })
  map("n", "<leader>sC", function() Snacks.picker.commands() end, { desc = "Commands" })
  map("n", "<leader>sd", function() Snacks.picker.diagnostics() end, { desc = "Diagnostics" })
  map("n", "<leader>sD", function() Snacks.picker.diagnostics_buffer() end, { desc = "Buffer Diagnostics" })
  map("n", "<leader>sh", function() Snacks.picker.help() end, { desc = "Help Pages" })
  map("n", "<leader>sH", function() Snacks.picker.highlights() end, { desc = "Highlights" })
  map("n", "<leader>si", function() Snacks.picker.icons() end, { desc = "Icons" })
  map("n", "<leader>sj", function() Snacks.picker.jumps() end, { desc = "Jumps" })
  map("n", "<leader>sk", function() Snacks.picker.keymaps() end, { desc = "Keymaps" })
  map("n", "<leader>sl", function() Snacks.picker.loclist() end, { desc = "Location List" })
  map("n", "<leader>sm", function() Snacks.picker.marks() end, { desc = "Marks" })
  map("n", "<leader>sM", function() Snacks.picker.man() end, { desc = "Man Pages" })
  map("n", "<leader>sp", function() Snacks.picker.files({ cwd = vim.fn.stdpath("config") .. "/lua/plugins" }) end, { desc = "Search Plugin Specs" })
  map("n", "<leader>sq", function() Snacks.picker.qflist() end, { desc = "Quickfix List" })
  map("n", "<leader>sR", function() Snacks.picker.resume() end, { desc = "Resume" })
  map("n", "<leader>su", function() Snacks.picker.undo() end, { desc = "Undo History" })
  map("n", "<leader>uC", function() Snacks.picker.colorschemes() end, { desc = "Colorschemes" })
  -- LSP
  map("n", "gd", function() Snacks.picker.lsp_definitions() end, { desc = "Goto Definition" })
  map("n", "gD", function() Snacks.picker.lsp_declarations() end, { desc = "Goto Declaration" })
  map("n", "gr", function() Snacks.picker.lsp_references() end, { nowait = true, desc = "References" })
  map("n", "gI", function() Snacks.picker.lsp_implementations() end, { desc = "Goto Implementation" })
  map("n", "gy", function() Snacks.picker.lsp_type_definitions() end, { desc = "Goto T[y]pe Definition" })
  map("n", "gai", function() Snacks.picker.lsp_incoming_calls() end, { desc = "C[a]lls Incoming" })
  map("n", "gao", function() Snacks.picker.lsp_outgoing_calls() end, { desc = "C[a]lls Outgoing" })
  map("n", "<leader>ss", function() Snacks.picker.lsp_symbols() end, { desc = "LSP Symbols" })
  map("n", "<leader>sS", function() Snacks.picker.lsp_workspace_symbols() end, { desc = "LSP Workspace Symbols" })
  -- Terminal & Lazygit
  map({ "n", "t" }, "<C-\\>", function() Snacks.terminal() end, { desc = "Toggle Terminal" })
  map({ "n", "t" }, "<C-_>", function() Snacks.terminal() end, { desc = "which_key_ignore" })
  map("n", "<leader>tt", function() Snacks.terminal(nil, { win = { position = "float", width = 0, height = 0, border = "none" } }) end, { desc = "Terminal Fullscreen" })
  map("n", "<leader>gg", function() Snacks.lazygit() end, { desc = "Lazygit" })
  map("n", "<leader>lf", function() Snacks.terminal({ "lf" }, { win = { style = "lazygit" } }) end, { desc = "List Files" })
  map("n", "<leader>ya", function() Snacks.terminal({ "yazi" }, { win = { style = "lazygit" } }) end, { desc = "Yazi" })
  map("n", "<leader>bt", function() Snacks.terminal({ "btm" }, { win = { style = "lazygit" } }) end, { desc = "Bottom" })
  map("n", "<leader>aa", function() require("common.agents").agents() end, { desc = "Agent" })
  map("n", "<leader>rr", send_line_to_terminal, { desc = "Run current line" })
  -- Other
  map("n", "<leader>z", function() Snacks.zen() end, { desc = "Toggle Zen Mode" })
  map("n", "<leader>Z", function() Snacks.zen.zoom() end, { desc = "Toggle Zoom" })
  map("n", "<leader>.", function() Snacks.scratch() end, { desc = "Toggle Scratch Buffer" })
  map("n", "<leader>S", function() Snacks.scratch.select() end, { desc = "Select Scratch Buffer" })
  map("n", "<leader>cR", function() Snacks.rename.rename_file() end, { desc = "Rename File" })
  map({ "n", "v" }, "<leader>gB", function() Snacks.gitbrowse() end, { desc = "Git Browse" })
  map("n", "<leader>un", function() Snacks.notifier.hide() end, { desc = "Dismiss All Notifications" })
  map({ "n", "t" }, "]]", function() Snacks.words.jump(vim.v.count1) end, { desc = "Next Reference" })
  map({ "n", "t" }, "[[", function() Snacks.words.jump(-vim.v.count1) end, { desc = "Prev Reference" })
  map("n", "<leader>N", function()
    Snacks.win({
      file = vim.api.nvim_get_runtime_file("doc/news.txt", false)[1],
      width = 0.6,
      height = 0.6,
      wo = { spell = false, wrap = false, signcolumn = "yes", statuscolumn = " ", conceallevel = 3 },
    })
  end, { desc = "Neovim News" })
  -- stylua: ignore end
end

local function extras()
  -- Setup some globals for debugging
  _G.dd = function(...)
    Snacks.debug.inspect(...)
  end
  _G.bt = function()
    Snacks.debug.backtrace()
  end

  -- Override print to use snacks for `:=` command
  if vim.fn.has("nvim-0.11") == 1 then
    ---@diagnostic disable-next-line: duplicate-set-field
    vim._print = function(_, ...)
      dd(...)
    end
  else
    vim.print = _G.dd
  end

  -- Create some toggle mappings
  Snacks.toggle.option("spell", { name = "Spelling" }):map("<leader>us")
  Snacks.toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
  Snacks.toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
  Snacks.toggle.diagnostics():map("<leader>ud")
  Snacks.toggle.line_number():map("<leader>ul")
  Snacks.toggle.option("conceallevel", { off = 0, on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2 }):map("<leader>uc")
  Snacks.toggle.treesitter():map("<leader>uT")
  Snacks.toggle.option("background", { off = "light", on = "dark", name = "Dark Background" }):map("<leader>ub")
  Snacks.toggle.inlay_hints():map("<leader>uh")
  Snacks.toggle.indent():map("<leader>ug")
  Snacks.toggle.dim():map("<leader>uD")
end

return {
  src = "https://github.com/folke/snacks.nvim",
  name = "snacks.nvim",
  version = vim.version.range("2.*"),
  data = {
    setup = function()
      require("snacks").setup({
        terminal = {
          win = {
            on_buf = function(self)
              setup_terminal_exit_keymap(self.buf)
            end,
            wo = {
              winbar = "",
            },
            keys = {
              hide_slash = { "<C-\\>", "hide", desc = "Hide Terminal", mode = { "t", "n" } },
            },
          },
        },
        bigfile = {
          setup = function(ctx)
            if vim.fn.exists(":NoMatchParen") ~= 0 then
              vim.cmd([[NoMatchParen]])
            end
            Snacks.util.wo(0, { foldmethod = "manual", statuscolumn = "", conceallevel = 0 })
            vim.b.completion = false
            vim.b.minianimate_disable = true
            vim.b.minihipatterns_disable = true
            vim.b.snacks_animate = false
            vim.schedule(function()
              if vim.api.nvim_buf_is_valid(ctx.buf) then
                vim.bo[ctx.buf].syntax = ctx.ft
              end
            end)
          end,
        },
        dashboard = {
          -- The default "startup" section requires lazy.nvim
          sections = {
            { section = "header" },
            { section = "keys", gap = 1, padding = 1 },
          },
          preset = {
            -- stylua: ignore
            ---@type snacks.dashboard.Item[]
            keys = {
              { icon = " ", key = "f", desc = "Find File", action = ":lua Snacks.dashboard.pick('files')" },
              { icon = " ", key = "n", desc = "New File", action = ":ene | startinsert" },
              { icon = " ", key = "g", desc = "Find Text", action = ":lua Snacks.dashboard.pick('live_grep')" },
              { icon = " ", key = ".", desc = "Recent Files", action = ":lua Snacks.dashboard.pick('oldfiles')" },
              { icon = " ", key = "c", desc = "Config", action = ":lua Snacks.dashboard.pick('files', {cwd = vim.fn.stdpath('config')})" },
              { icon = " ", key = "r", desc = "Restore Session", action = ":lua require('persistence').load()" },
              { icon = "󰒲 ", key = "p", desc = "Pack List", action = ":lua vim.pack.update(nil, { offline = true })" },
              { icon = "󰚰 ", key = "u", desc = "Pack Upgrade", action = ":lua vim.pack.update()" },
              { icon = " ", key = "q", desc = "Quit", action = ":qa" },
            },
          },
        },

        explorer = { enabled = true },
        indent = { enabled = true },
        input = { enabled = true },
        notifier = {
          enabled = true,
          timeout = 3000,
        },
        picker = {
          sources = {
            files = {
              layout = {
                fullscreen = true,
              },
            },
            grep = {
              layout = {
                fullscreen = true,
              },
            },
            explorer = {
              win = {
                list = {
                  keys = {
                    ["<A-h>"] = false,
                    ["<A-i>"] = false,
                  },
                },
              },
            },
          },
        },
        quickfile = { enabled = true },
        scroll = {
          enabled = not vim.g.is_windows,
        },
        statuscolumn = { enabled = true },
        words = { enabled = true },
        styles = {
          lazygit = {
            height = 0,
            width = 0,
            border = "none",
          },
          notification = {
            wo = { wrap = true }, -- Wrap notifications
          },
        },
      })
      keys()
      extras()
    end,
  },
}
