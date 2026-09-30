require("nvim-treesitter").setup()
require("nvim-treesitter").install({ "python", "nix", "bash", "lua", "vim", "markdown" })

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "python", "nix", "bash", "lua", "vim", "markdown" },
  callback = function()
    vim.treesitter.start()
    vim.bo.indentexpr = "v:lua.require('nvim-treesitter').indentexpr()"
  end,
})
