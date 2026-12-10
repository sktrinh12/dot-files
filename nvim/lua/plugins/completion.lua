return {
  {
    "saghen/blink.cmp",
    version = "1.*",
    event = "InsertEnter",
    opts = {
      keymap = { preset = "enter" }, -- <CR> accepts; <C-n>/<C-p> navigate; <C-space> opens
      completion = {
        menu = { border = "rounded" },
        documentation = { auto_show = true, window = { border = "rounded" } },
      },
      sources = {
        default = { "lsp", "path", "buffer" },
        per_filetype = { codecompanion = { "codecompanion" } },
      },
    },
  },
}
