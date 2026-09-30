local dap = require("dap")
local dap_python = require("dap-python")

dap_python.setup("python3")

table.insert(dap.configurations.python, {
  name = "Launch current file",
  type = "python",
  request = "launch",
  program = function()
    return vim.fn.expand("%")
  end,
  cwd = function()
    return vim.fn.getcwd()
  end,
})

local map = vim.keymap.set
map("n", "<leader>db", function()
  dap.toggle_breakpoint()
end, { desc = "Add breakpoint" })
map("n", "<leader>dB", function()
  dap.list_breakpoints()
end, { desc = "See breakpoints" })
map("n", "<leader>di", function()
  dap.set_breakpoint(vim.fn.input("Breakpoint condition: "))
end, { desc = "Add conditional breakpoint" })
map("n", "<leader>dr", function()
  dap.continue()
end, { desc = "Run debug" })
