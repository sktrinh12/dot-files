local map = vim.keymap.set

-- Diagnostics ( ]d / [d / K are 0.11+ defaults )
map("n", "<leader>e", vim.diagnostic.open_float, { desc = "Show diagnostic in float" })
map("n", "<leader>q", vim.diagnostic.setloclist, { desc = "Open diagnostics list" })

-- Clear search highlight
map("n", "<Esc>", "<cmd>nohlsearch<CR>", { silent = true })

-- Buffers: use the built-in ]b / [b (and keep <Tab>/<C-i> jumplist working)

-- Edit config
map("n", "<leader>ev", function()
  vim.cmd.edit(vim.fn.stdpath("config") .. "/lua/config/options.lua")
end, { desc = "Edit options.lua" })

-- Expand `cc` to CodeCompanion only at the start of a command line
-- (keeps the real :cc quickfix command working)
vim.cmd([[cab <expr> cc (getcmdtype() == ':' && getcmdpos() == 1) ? 'CodeCompanion' : 'cc']])
