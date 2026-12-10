return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local Spinner = require("lualine.component"):extend()

      local function safe_buf_get_chat(bufnr)
        local cc = package.loaded["codecompanion"]
        if not cc then return nil end
        local ok, chat = pcall(cc.buf_get_chat, bufnr)
        return ok and chat or nil
      end

      local function get_display_info(chat)
        if not chat then return nil end

        local adapter_name = "Unknown"
        local model_name = ""

        if chat.adapter then
          if chat.adapter.name == "openrouter" then
            adapter_name = "OpenRouter"
          elseif chat.adapter.name and chat.adapter.name ~= "openai" then
            adapter_name = chat.adapter.name:gsub("^%l", string.upper)
          elseif chat.adapter.formatted_name and chat.adapter.formatted_name ~= "OpenAI" then
            adapter_name = chat.adapter.formatted_name
          else
            adapter_name = "OpenRouter"
          end
        end

        local possible_sources = {
          chat.adapter and chat.adapter.model and chat.adapter.model.name,
          chat.adapter and chat.adapter.parameters and chat.adapter.parameters.model,
          chat.model,
          chat.opts and chat.opts.model,
        }

        for _, source in ipairs(possible_sources) do
          if source and source ~= "" then
            model_name = tostring(source)
            break
          end
        end

        if model_name ~= "" then
          model_name = model_name:gsub("^[^/]+/", "") -- strip provider prefix
          return string.format("%s • %s", adapter_name, model_name)
        end
        return adapter_name
      end

      function Spinner:init(options)
        Spinner.super.init(self, options)
        self.processing = false
        self.spinner_index = 1
        self.spinner_symbols = { "⠋", "⠙", "⠹", "⠸", "⠼", "⠴", "⠦", "⠧", "⠇", "⠏" }
        self.spinner_symbols_len = #self.spinner_symbols
        self.current_info = nil

        local group = vim.api.nvim_create_augroup("CodeCompanionHooks", { clear = true })

        vim.api.nvim_create_autocmd("User", {
          pattern = "CodeCompanionRequest*",
          group = group,
          callback = function(event)
            if event.match == "CodeCompanionRequestStarted" then
              self.processing = true
            elseif event.match == "CodeCompanionRequestFinished" then
              self.processing = false
            end
            self.current_info = get_display_info(safe_buf_get_chat(vim.api.nvim_get_current_buf()))
            vim.cmd("redrawstatus")
          end,
        })

        vim.api.nvim_create_autocmd("BufEnter", {
          group = group,
          callback = function()
            self.current_info = get_display_info(safe_buf_get_chat(vim.api.nvim_get_current_buf()))
            vim.cmd("redrawstatus")
          end,
        })

        vim.api.nvim_create_autocmd("User", {
          pattern = "CodeCompanionChatAdapter",
          group = group,
          callback = function()
            self.current_info = get_display_info(safe_buf_get_chat(vim.api.nvim_get_current_buf()))
            vim.cmd("redrawstatus")
          end,
        })
      end

      function Spinner:update_status()
        if not self.current_info then return "" end
        if self.processing then
          self.spinner_index = (self.spinner_index % self.spinner_symbols_len) + 1
          return self.current_info .. " " .. self.spinner_symbols[self.spinner_index]
        end
        return self.current_info
      end

      require("lualine").setup({
        options = {
          icons_enabled = true,
          theme = "auto",
          refresh = { statusline = 100 },
        },
        sections = {
          lualine_a = { { "filename", path = 1 } },
          lualine_x = { Spinner, "encoding", "fileformat", "filetype" },
        },
      })
    end,
  },
}
