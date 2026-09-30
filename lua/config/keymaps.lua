local map = vim.keymap.set

map("n", "<leader>e", function()
  vim.diagnostic.open_float(nil, { scope = "cursor" })
end, { desc = "Preview error" })
