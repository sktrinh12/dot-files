return {
  {
    "nvim-treesitter/nvim-treesitter",
    branch = "main",
    lazy = false, -- the main branch does not support lazy-loading
    build = ":TSUpdate",
    config = function()
      local ts = require("nvim-treesitter")
      ts.setup()

      -- Requires the `tree-sitter` CLI on your PATH
      ts.install({
        "bash", "javascript", "typescript", "tsx", "python", "sql", "groovy",
        "yaml", "json", "css", "dockerfile", "gitcommit", "diff",
        "markdown", "markdown_inline",
        "lua", "vim", "vimdoc", "query", "regex",
      })

      vim.treesitter.language.register("json", "jsonc")

      vim.api.nvim_create_autocmd("FileType", {
        group = vim.api.nvim_create_augroup("user_treesitter", { clear = true }),
        callback = function(args)
          if pcall(vim.treesitter.start) then
            vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
          end
        end,
      })
    end,
  },
}
