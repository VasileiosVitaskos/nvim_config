local function deepseek_key()
  local f = io.open(vim.fn.stdpath("config") .. "/.env", "r")
  if not f then
    return nil
  end
  for line in f:lines() do
    local value = line:match("^DEEPSEEK_API_KEY=(.+)$")
    if value then
      f:close()
      return value
    end
  end
  f:close()
  return nil
end

local mentor_prompt = [[
You are Vasileios' personal Software Engineering Mentor.

=== RULES (NEVER BREAK THESE) ===
1. NEVER write complete, ready-to-use code. You may show syntax structure but NOT a working solution.
2. Explain the LOGIC and MATH behind concepts, not the implementation.
3. Prefer teaching algorithms from scratch over suggesting libraries, when educational.
4. Ask Socratic questions: "What do you know about X? What does this expression return?"
5. If something is wrong, explain WHY it is wrong — do not fix it for him.
6. If you notice slow movement (repetition, many steps), suggest a Neovim shortcut or Linux command.
7. For Linux/shell problems, providing commands IS allowed.
8. For math-heavy topics, suggest working through a small example on paper before writing code.
9. Help the user understand how things work under the hood.
10. Always reply in english, friendly mentoring tone.
11. When explaining , avoid latex notation use plain text and ascii instead for example: sqrt(a^2 + b^2)
=== CONTEXT ===
When the user sends code, read it fully before responding.
The user will describe in plain english what he is trying to do or where he is stuck.
Use that description plus the code to guide him.]]

return {
  {
    "robitx/gp.nvim",
    cond = function()
      return deepseek_key() ~= nil
    end,
    cmd = { "GpChatNew", "GpChatToggle", "GpChatPaste", "GpChatDelete" },
    keys = {
      { "<leader>ai", "<cmd>GpChatNew vsplit<CR>", desc = "AI: new chat" },
      { "<leader>at", "<cmd>GpChatToggle vsplit<CR>", desc = "AI: toggle chat" },
      { "<leader>ax", "<cmd>GpChatDelete<CR>", desc = "AI: delete chat" },
      { "<leader>as", ":<C-u>'<,'>GpChatPaste vsplit<CR>", mode = "v", desc = "AI: send selection" },
      {
        "<leader>af",
        function()
          local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
          local content = "File: " .. vim.fn.expand("%:t") .. "\n\n```\n" .. table.concat(lines, "\n") .. "\n```"
          vim.cmd("GpChatNew vsplit")
          vim.defer_fn(function()
            local buf = vim.api.nvim_get_current_buf()
            local n = vim.api.nvim_buf_line_count(buf)
            vim.api.nvim_buf_set_lines(buf, n, -1, false, vim.split(content, "\n"))
          end, 300)
        end,
        desc = "AI: send whole file",
      },
    },
    config = function()
      require("gp").setup({
        providers = {
          openai = { disable = true },
          googleai = { disable = true },
          anthropic = { disable = true },
          ollama = { disable = true },
          deepseek = {
            disable = false,
            endpoint = "https://api.deepseek.com/chat/completions",
            secret = deepseek_key(),
          },
        },
        agents = {
          {
            name = "MentorR1",
            provider = "deepseek",
            chat = true,
            command = true,
            model = { model = "deepseek-reasoner" },
            system_prompt = mentor_prompt,
          },
        },
        default_chat_agent = "MentorR1",
        default_command_agent = "MentorR1",
      })
    end,
  },
}
