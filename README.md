# nvim

Personal Neovim config. Plain Lua, no Nix required — plugins are managed by
Neovim 0.12's built-in `vim.pack`.

## Use it

```sh
git clone https://github.com/sombrer0dev/nvim ~/.config/nvim
```

Requires Neovim >= 0.12 and a C compiler (for treesitter parsers) and the
`tree-sitter` CLI on `$PATH`. LSP servers, formatters, and debuggers (nil,
nixfmt, ty, ruff, mypy, debugpy, bash-language-server, shellcheck, shfmt)
are expected to be on `$PATH` too — install them however makes sense on
your system. `nix develop` in this repo drops you into a shell with all of
them plus a matching Neovim.

On NixOS, [nix-config](https://github.com/sombrer0dev/nix-config) symlinks
this repo into `~/.config/nvim` and provides those tools via home-manager.
