return {
  {
    "folke/tokyonight.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      vim.cmd.colorscheme("tokyonight")
    end,
  },

  { "neovim/nvim-lspconfig" }, -- supplies server defaults (ts_ls etc.)

  {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = { { "<C-n>", "<cmd>NvimTreeFindFileToggle<CR>", desc = "File tree" } },
    config = function()
      require("nvim-web-devicons").setup({
        override = {
          nf = { icon = "󰚄", color = "#04c19e", name = "Nextflow" },
        },
      })
      require("nvim-tree").setup({
        filters = { dotfiles = false, git_ignored = false },
      })
    end,
  },

  {
    "stevearc/conform.nvim",
    event = "BufWritePre",
    cmd = "ConformInfo",
    keys = {
      {
        "<leader>m",
        function()
          require("conform").format({ lsp_format = "fallback", timeout_ms = 60000 })
        end,
        mode = { "n", "v" },
        desc = "Format file or range",
      },
    },
    opts = {
      formatters = {
        sqlparse = {
          command = "python",
          args = { vim.fn.expand("~/Documents/scripts/sql_format.py"), "-" },
          stdin = true,
        },
      },
      formatters_by_ft = {
        javascript = { "prettier" },
        typescript = { "prettier" },
        javascriptreact = { "prettier" },
        typescriptreact = { "prettier" },
        json = { "prettier" },
        markdown = { "prettier" },
        css = { "prettier" },
        scss = { "prettier" },
        sh = { "shfmt" },
        sql = { "sqlparse" },
        python = { "ruff_format" },
        groovy = { lsp_format = "prefer" },
      },
    },
  },

  {
    "ibhagwan/fzf-lua",
    cmd = "FzfLua",
    keys = {
      { "<leader>f",  function() require("fzf-lua").files() end,         desc = "Fzf Files" },
      { "<leader>rg", function() require("fzf-lua").live_grep() end,     desc = "Fzf Grep" },
      { "<leader>b",  function() require("fzf-lua").buffers() end,       desc = "Fzf Buffers" },
      { "<leader>R",  function() require("fzf-lua").registers() end,     desc = "Fzf Registers" },
      { "<leader>s",  function() require("fzf-lua").spell_suggest() end, desc = "Spelling Suggestions" },
    },
    init = function()
      vim.ui.select = function(items, opts, on_choice)
        require("lazy").load({ plugins = { "fzf-lua" } })
        return vim.ui.select(items, opts, on_choice)
      end
    end,
    opts = {
      files = {
        rg_opts = "--color=never --files --hidden --no-ignore -g '!.git/'",
      },
      fzf_opts = { ["--wrap"] = true },
    },
    config = function(_, opts)
      require("fzf-lua").setup(opts)
      require("fzf-lua").register_ui_select() -- fzf for code actions / vim.ui.select
    end,
  },

  {
    "tpope/vim-fugitive",
    cmd = { "Git", "G", "Gedit", "Gdiffsplit", "Gvdiffsplit", "Gwrite", "Gread" },
  },
}
