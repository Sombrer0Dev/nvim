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

require("lint").linters_by_ft = {
  python = { "pylint" },
}

vim.keymap.set("n", "<leader>F", function()
  require("conform").format({ async = true, lsp_fallback = true }, function()
    require("lint").try_lint()
  end)
end, { desc = "Format + lint buffer" })
