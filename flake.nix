{
  description = "Minimal Python project using uv and nix";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-24.05";
    flake-utils.url = "github:numtide/flake-utils";
    uv2nix.url = "github:nix-community/uv2nix";
  };

  outputs = { self, nixpkgs, flake-utils, uv2nix }:
    flake-utils.lib.eachDefaultSystem (system:
      let
        pkgs = import nixpkgs { inherit system; };
        uv2nixLib = uv2nix.lib.${system};
        pythonEnv = uv2nixLib.mkPythonEnv {
          src = ./.;
        };
      in {
        devShell = pkgs.mkShell {
          buildInputs = [ pythonEnv ];
        };
      }
    );
}