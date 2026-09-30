local ss = require("smart-splits")
ss.setup()

local map = vim.keymap.set
map("n", "<A-h>", ss.move_cursor_left)
map("n", "<A-j>", ss.move_cursor_down)
map("n", "<A-k>", ss.move_cursor_up)
map("n", "<A-l>", ss.move_cursor_right)

map("n", "<A-S-h>", ss.resize_left)
map("n", "<A-S-j>", ss.resize_down)
map("n", "<A-S-k>", ss.resize_up)
map("n", "<A-S-l>", ss.resize_right)
