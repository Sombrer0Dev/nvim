require("blink.cmp").setup({
  completion = {
    documentation = { auto_show = true },
  },
  fuzzy = { implementation = "prefer_rust" },
  keymap = { preset = "default" },
  sources = {
    default = { "lsp", "path", "snippets", "buffer", "ripgrep", "git" },
    providers = {
      lsp = {
        name = "LSP",
        module = "blink.cmp.sources.lsp",
        score_offset = 90,
      },
      git = {
        module = "blink-cmp-git",
        name = "git",
        score_offset = 100,
        opts = {
          commit = {},
          git_centers = {
            git_hub = {},
          },
        },
      },
      ripgrep = {
        async = true,
        module = "blink-ripgrep",
        name = "Ripgrep",
        score_offset = 100,
        opts = {
          prefix_min_len = 3,
          context_size = 5,
          max_filesize = "1M",
          project_root_marker = ".git",
          project_root_fallback = true,
          search_casing = "--ignore-case",
          additional_rg_options = {},
          fallback_to_regex_highlighting = true,
          ignore_paths = {},
          additional_paths = {},
          debug = false,
        },
      },
    },
  },
})

require("blink.indent").setup()

require("blink.pairs").download():pwait(60000)
require("blink.pairs").setup()
