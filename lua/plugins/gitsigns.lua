local gitsigns = require("gitsigns")
gitsigns.setup({
  current_line_blame = true,
  current_line_blame_opts = {
    virt_text = true,
    virt_text_pos = "eol",
    delay = 300,
  },
})

local map = vim.keymap.set
map("n", "]g", function()
  gitsigns.next_hunk()
end, { desc = "Next git hunk" })
map("n", "[g", function()
  gitsigns.prev_hunk()
end, { desc = "Previous git hunk" })
map("n", "<leader>gb", function()
  gitsigns.toggle_current_line_blame()
end, { desc = "Toggle line blame" })
map("n", "<leader>gB", function()
  gitsigns.blame_line({ full = true })
end, { desc = "Blame full file" })
map("n", "<leader>ge", function()
  gitsigns.preview_hunk()
end, { desc = "Preview git hunk" })
