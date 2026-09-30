require("neotest").setup({
  adapters = {
    require("neotest-python")({
      dap = { justMyCode = false },
    }),
  },
})

vim.keymap.set("n", "<leader>tr", function()
  require("neotest").run.run()
end, { desc = "Run tests" })
