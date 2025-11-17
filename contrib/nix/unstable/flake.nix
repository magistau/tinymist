# https://wiki.nixos.org/wiki/Flakes
{
  description = "A flake configuration to use tinymist CLI from unstable nixpkgs";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    systems.url = "github:nix-systems/default";
  };

  outputs =
    {
      systems,
      flake-parts,
      ...
    }@inputs:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import systems;
      perSystem =
        { pkgs, ... }:
        {
          devShells.default = pkgs.mkShell {
            packages = [ pkgs.tinymist ];
            shellHook = ''
              echo "Got tinymist from nixpkgs unstable channel"
            '';
          };

        };
    };
}
