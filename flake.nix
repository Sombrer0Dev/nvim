{
  description = "Portable nvim config dev shell (neovim + LSP/formatter/debugger tooling)";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    flake-utils.url = "github:numtide/flake-utils";
  };

  outputs =
    { nixpkgs, flake-utils, ... }:
    flake-utils.lib.eachDefaultSystem (
      system:
      let
        pkgs = import nixpkgs { inherit system; };
      in
      {
        devShells.default = pkgs.mkShell {
          packages = with pkgs; [
            neovim
            git
            ripgrep
            fd
            tree-sitter

            nil
            nixfmt

            ty
            ruff
            mypy
            python3Packages.debugpy

            bash-language-server
            shellcheck
            shfmt
          ];
        };
      }
    );
}
