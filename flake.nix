{
  description = "Minimal Python project using uv and nix";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
    flake-utils.url = "github:numtide/flake-utils";
    uv2nix.url = "github:pyproject-nix/uv2nix";
  };

  outputs = { self, nixpkgs, flake-utils, uv2nix }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        pythonEnv = uv2nix.packages.${system}.default or uv2nix.packages.${system}.pythonEnv;
      in {
        devShell = pkgs.mkShell {
          buildInputs = [ pythonEnv ];
        };
      }
    );
}