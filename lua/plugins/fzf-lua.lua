require("fzf-lua").setup({
  "fzf-tmux",
  files = { formatter = "path.filename_first" },
})

local map = vim.keymap.set
map("n", "<leader>f", "<Nop>", { desc = "Find" })
map("n", "<leader>ff", "<cmd>FzfLua files<CR>", { desc = "Find files" })
map("n", "<leader>fg", "<cmd>FzfLua live_grep<CR>", { desc = "Live grep" })
map("n", "<leader>fw", "<cmd>FzfLua grep_cword<CR>", { desc = "Grep word" })
