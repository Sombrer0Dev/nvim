-- nil_ls, bashls and pyright ship ready-made configs in nvim-lspconfig's
-- lsp/ dir, picked up automatically by vim.lsp.enable().
vim.lsp.enable({ "nil_ls", "bashls", "pyright" })

-- ty has no nvim-lspconfig entry yet, so configure it manually.
vim.lsp.config("ty", {
  cmd = { "ty", "server" },
  filetypes = { "python" },
  root_markers = { "pyproject.toml", "ty.toml", ".git" },
})
vim.lsp.enable("ty")
