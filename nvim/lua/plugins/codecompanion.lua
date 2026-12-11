return {
  {
    "olimorris/codecompanion.nvim",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-treesitter/nvim-treesitter",
    },
    cmd = { "CodeCompanion", "CodeCompanionChat", "CodeCompanionActions" },
    keys = {
      { "<leader>a", "<cmd>CodeCompanionChat Toggle<CR>", mode = { "n", "v" }, desc = "AI chat" },
      { "<leader>l", "<cmd>CodeCompanion /log<CR>", desc = "Log work notes" },
    },
    config = function()
      require("codecompanion").setup({
        adapters = {
          http = {
            gemini = function()
              -- GEMINI_API_KEY
              return require("codecompanion.adapters").extend("gemini", {
                schema = {
                  model = { default = "gemini-2.5-flash" },
                },
              })
            end,

            glm = function()
              return require("codecompanion.adapters").extend("openai_compatible", {
                name = "glm",
                url = "https://api.z.ai/api/paas/v4/chat/completions",
                env = { api_key = "ZAI_API_KEY" },
                schema = {
                  model = { default = "glm-4.7-flash" },
                },
              })
            end,

          },
        },
        interactions = {
          chat = {
            adapter = "gemini",
            slash_commands = {
              fetch = { opts = { adapter = "jina" } },
            },
            tools = {
              fetch_webpage = { opts = { adapter = "jina" } },
            },
          },
          inline = { adapter = "gemini" },
          cmd = { adapter = "gemini" },
        },
        opts = { log_level = "ERROR" },
        prompt_library = {
          ["Log work notes"] = {
            interaction = "chat",
            description = "Log note sections into sqlite work database",
            opts = {
              is_slash_cmd = true,
              alias = "log",
              auto_submit = true,
              stop_context_insertion = true,
              ignore_system_prompt = true,
              adapter = {
                name = "gemini",
                model = "gemini-2.5-flash",
              },
            },
            prompts = {
              {
                role = "system",
                content = "You convert work notes into shell commands. Output only what is asked for. Never edit or rewrite the note, and never write application code.",
              },
              {
                role = "user",
                content = function(context)
                  local path = vim.api.nvim_buf_get_name(context.bufnr)
                  local client = vim.fn.fnamemodify(path, ":h:h:h:t")
                  local lines = vim.api.nvim_buf_get_lines(context.bufnr, 0, -1, false)

                  -- Split the note into sections whose heading starts with a work item id
                  local sections, current = {}, nil
                  local in_fence = false
                  for _, line in ipairs(lines) do
                    if line:match("^%s*```") then in_fence = not in_fence end

                    local hashes, rest
                    if not in_fence then
                      hashes, rest = line:match("^(#+)%s+(.*)$")
                    end

                    if hashes then
                      local id = rest:match("^([A-Z]+%-?%d+)%f[%W]")
                      if id then
                        current = { id = id, level = #hashes, body = {} }
                        table.insert(sections, current)
                      elseif current and #hashes <= current.level then
                        current = nil -- same/higher-level non-work-item heading ends the section
                      elseif current then
                        table.insert(current.body, line)
                      end
                    elseif current then
                      table.insert(current.body, line)
                    end
                  end

                  if #sections == 0 then
                    return "Reply only with: No work item sections found."
                  end

                  local parts = {}
                  for _, s in ipairs(sections) do
                    table.insert(parts, string.format(
                      "=== %s ===\n%s\n\nTEMPLATE:\ntlog log --start : --end : --category \"informatics work\" --client %s --desc \"%s - <DESCRIPTION>\"",
                      s.id, table.concat(s.body, "\n"), client, s.id
                    ))
                  end

                  return [[
For each section below, write one line by copying its TEMPLATE exactly and replacing <DESCRIPTION> with a single concise sentence (no trailing period) summarizing what the section's notes say was done.
Use only information from that section's own notes. Do not change anything else in the template, including the ID.
Output one fenced ```bash block containing the lines, and nothing else.

]] .. table.concat(parts, "\n\n")
                end,
              },
            },
          },
        },
      })

      -- Don't auto-fetch URLs pasted as markdown links in chat messages; local
      -- file links are still attached. Use /fetch explicitly if ever needed.
      local ok, parser = pcall(require, "codecompanion.interactions.chat.parser")
      if ok then
        local context_paths = parser.context_paths
        parser.context_paths = function(chat, opts)
          local links = context_paths(chat, opts)
          if not links then
            return nil
          end
          links = vim.tbl_filter(function(link)
            return not link.destination:match("^https?://")
          end, links)
          return vim.tbl_isempty(links) and nil or links
        end
      end
    end,
  },
}
