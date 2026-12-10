vim.diagnostic.config({
  severity_sort = true,
  virtual_text = { spacing = 2 },
  float = { border = "rounded" },
})

vim.lsp.config("nextflow_ls", {
  cmd = {
    "java",
    "-jar",
    vim.fn.expand("~/.local/share/nextflow-ls/nextflow-language-server.jar"),
  },
  filetypes = { "groovy" },
  root_markers = { "nextflow.config", ".git" },
})

-- Merges with nvim-lspconfig's built-in ts_ls defaults
vim.lsp.config("ts_ls", {
  on_attach = function(client)
    client.server_capabilities.documentFormattingProvider = false -- prettier handles it
  end,
})

vim.lsp.enable({ "nextflow_ls", "ts_ls" })
