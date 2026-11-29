local agent_names = { "Codex", "Claude", "Gemini" }
local last_agent

local function open_agent(agent, ...)
  if not agent then
    return
  end

  local snacks = _G.Snacks
  if not (snacks and snacks.terminal) then
    vim.notify("Snacks terminal is unavailable", vim.log.levels.WARN)
    return
  end

  local command = agent:lower()
  if vim.fn.executable(command) ~= 1 then
    vim.notify(agent .. " executable not found in PATH", vim.log.levels.WARN)
    return
  end

  snacks.terminal({ command, ... }, { win = { style = "lazygit" } })
  last_agent = agent
end

local function open_last_agent()
  if last_agent then
    open_agent(last_agent)
  else
    vim.ui.select(agent_names, { prompt = "Select an AI agent" }, function(agent)
      open_agent(agent)
    end)
  end
end

return {
  -- stylua: ignore
  setup = function()
    vim.keymap.set("n", "<leader>aa", open_last_agent, { desc = "Last AI Agent" })
    vim.keymap.set("n", "<leader>ac", function() open_agent("Codex") end, { desc = "Agent Codex" })
    vim.keymap.set("n", "<leader>ad", function() open_agent("Claude") end, { desc = "Agent Claude" })
    vim.keymap.set("n", "<leader>ag", function() open_agent("Gemini") end, { desc = "Agent Gemini" })
    vim.keymap.set("n", "<leader>aC", function() open_agent("Codex", "resume", "--last") end, { desc = "Resume Codex" })
    vim.keymap.set("n", "<leader>aD", function() open_agent("Claude", "--continue") end, { desc = "Resume Claude" })
    vim.keymap.set("n", "<leader>aG", function() open_agent("Gemini", "--resume", "latest") end, { desc = "Resume Gemini" })
  end,
}
