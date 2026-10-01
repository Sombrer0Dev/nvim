-- ZiTheme (https://github.com/Sombrer0Dev/ZiTheme) — zitheme.yaml there is
-- the source of truth; this palette is a hand-synced copy, same approach
-- the ZiTheme README documents for non-Nix consumers.
local palette = {
  base00 = "#1c1c1c",
  base01 = "#262626",
  base02 = "#303030",
  base03 = "#6b6b6b",
  base04 = "#949494",
  base05 = "#d0d0d0",
  base06 = "#e6e6e6",
  base07 = "#f2f2f2",
  base08 = "#e06c75",
  base09 = "#d19a66",
  base0A = "#e5c07b",
  base0B = "#98c379",
  base0C = "#56b6c2",
  base0D = "#61afef",
  base0E = "#d47d94",
  base0F = "#be5046",
}

require("mini.base16").setup({ palette = palette, use_cterm = true })

-- ZiTheme overrides layered on top of mini.base16's generated groups.
local function apply_overrides()
  -- mini.base16 leaves EndOfBuffer/NonText (the `~` filler rows) background
  -- unset, so they fall through to the terminal's own bg instead of
  -- ZiTheme's base00 -- fine for transparent-terminal setups, but this one
  -- isn't, so pin it to avoid a seam between the buffer and filler rows.
  vim.api.nvim_set_hl(0, "EndOfBuffer", { fg = palette.base03, bg = palette.base00 })
  vim.api.nvim_set_hl(0, "NonText", { fg = palette.base03, bg = palette.base00 })

  -- Function/error styling (see ZiTheme's DESIGN.md): functions get the
  -- signature red (base08) instead of the spec-conventional blue (base0D),
  -- italicized so they don't read as errors, which stay base08 too but
  -- undercurl instead.
  vim.api.nvim_set_hl(0, "Function", { fg = palette.base08, italic = true })
  vim.api.nvim_set_hl(0, "@function", { fg = palette.base08, italic = true })
  vim.api.nvim_set_hl(0, "@function.call", { fg = palette.base08, italic = true })
  vim.api.nvim_set_hl(0, "@function.method", { fg = palette.base08, italic = true })
  vim.api.nvim_set_hl(0, "@function.method.call", { fg = palette.base08, italic = true })
  vim.api.nvim_set_hl(0, "@function.builtin", { fg = palette.base08, italic = true })

  vim.api.nvim_set_hl(0, "Error", { fg = palette.base08, undercurl = true })
  vim.api.nvim_set_hl(0, "DiagnosticError", { fg = palette.base08, undercurl = true })
  vim.api.nvim_set_hl(0, "DiagnosticUnderlineError", { sp = palette.base08, undercurl = true })
end

apply_overrides()
vim.api.nvim_create_autocmd("ColorScheme", { pattern = "*", callback = apply_overrides })
