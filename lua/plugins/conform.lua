require("conform").setup({
  format_on_save = {
    lsp_fallback = true,
    timeout_ms = 500,
  },
  formatters_by_ft = {
    python = { "ruff_format" },
    nix = { "nixfmt" },
    sh = { "shfmt" },
    bash = { "shfmt" },
  },
})

vim.keymap.set("n", "<leader>F", function()
  require("conform").format({ async = true, lsp_fallback = true })
end, { desc = "Format buffer" })
