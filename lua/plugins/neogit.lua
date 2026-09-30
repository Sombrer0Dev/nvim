require("neogit").setup()

local map = vim.keymap.set
map("n", "<leader>gg", "<cmd>Neogit<CR>", { desc = "Open Neogit" })
map("n", "<leader>gc", "<cmd>NeogitLog<CR>", { desc = "Open commit log" })
