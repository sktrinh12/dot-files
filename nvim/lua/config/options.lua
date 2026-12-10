-- ui2: floating message window, no more "Press ENTER" (0.12, experimental)
pcall(function()
  require("vim._core.ui2").enable({
    enable = true,
    msg = {
      targets = "msg", -- "cmd" | "msg" | "pager"
      msg = { height = 0.5, timeout = 4000 },
    },
  })
end)

local o = vim.o

o.number = true
o.relativenumber = true
o.cursorline = true
o.signcolumn = "yes"
o.scrolloff = 8
o.winborder = "rounded" -- borders on all floats (0.11+)

o.shiftwidth = 2
o.tabstop = 2
o.softtabstop = 2
o.expandtab = true

o.ignorecase = true
o.smartcase = true
o.splitright = true
o.splitbelow = true
o.undofile = true
o.confirm = true
o.swapfile = false
o.clipboard = "unnamedplus"

local group = vim.api.nvim_create_augroup("user_options", { clear = true })

-- SQL comment string
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = "sql",
  callback = function()
    vim.bo.commentstring = "-- %s"
  end,
})

-- Spell checking for prose-like filetypes
vim.api.nvim_create_autocmd("FileType", {
  group = group,
  pattern = { "html", "markdown", "text" },
  callback = function()
    vim.opt_local.spell = true
  end,
})

-- Nextflow filetype
vim.filetype.add({
  extension = { nf = "groovy" },
  pattern = { [".*%.nf%.test"] = "groovy" },
})

-- Custom spell highlight, re-applied after every colorscheme change
local function set_spell_hl()
  vim.api.nvim_set_hl(0, "SpellBad", {
    fg = "#FF6F61",
    undercurl = true,
    sp = "#FF6F61",
  })
end

set_spell_hl()
vim.api.nvim_create_autocmd("ColorScheme", {
  group = group,
  callback = set_spell_hl,
})
