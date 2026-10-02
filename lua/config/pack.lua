vim.pack.add({
  -- deps
  "https://github.com/nvim-lua/plenary.nvim",
  "https://github.com/nvim-neotest/nvim-nio",

  -- theme
  "https://github.com/echasnovski/mini.nvim",

  -- completion
  "https://github.com/saghen/blink.lib",
  { src = "https://github.com/saghen/blink.cmp", version = vim.version.range("1.*") },
  { src = "https://github.com/saghen/blink.indent", version = vim.version.range("2.*") },
  { src = "https://github.com/saghen/blink.pairs", version = vim.version.range("0.*") },
  "https://github.com/mikavilpas/blink-ripgrep.nvim",
  "https://github.com/Kaiser-Yang/blink-cmp-git",

  -- formatting / linting
  "https://github.com/stevearc/conform.nvim",
  "https://github.com/mfussenegger/nvim-lint",

  -- lsp
  "https://github.com/neovim/nvim-lspconfig",

  -- debugging
  "https://github.com/mfussenegger/nvim-dap",
  "https://github.com/mfussenegger/nvim-dap-python",

  -- testing
  "https://github.com/nvim-neotest/neotest",
  "https://github.com/nvim-neotest/neotest-python",

  -- git
  "https://github.com/lewis6991/gitsigns.nvim",
  "https://github.com/NeogitOrg/neogit",

  -- files / fuzzy find
  "https://github.com/stevearc/oil.nvim",
  "https://github.com/refractalize/oil-git-status.nvim",
  "https://github.com/ibhagwan/fzf-lua",

  -- editing
  "https://github.com/mrjones2014/smart-splits.nvim",
  "https://github.com/folke/which-key.nvim",
  { src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
})
