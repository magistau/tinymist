# Docs: ./docs/tinymist/nix.typ
{
  description = "Collecting nix configurations in tinymist repository.";
  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:nixos/nixpkgs?ref=nixos-unstable";
    systems.url = "github:nix-systems/default";
    tinymist-unstable = {
      url = "path:contrib/nix/unstable";
      inputs = {
        systems.follows = "systems";
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
      };
    };
    tinymist-dev = {
      url = "path:contrib/nix/dev";
      inputs = {
        systems.follows = "systems";
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
      };
    };
    tinymist-nixvim = {
      url = "path:editors/neovim/samples/nixvim";
      inputs = {
        systems.follows = "systems";
        flake-parts.follows = "flake-parts";
        nixpkgs.follows = "nixpkgs";
      };
    };
  };

  outputs =
    inputs@{
      flake-parts,
      systems,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } {
      systems = import systems;
      perSystem =
        { inputs', ... }:
        {
          # apps.default = tinymist-dev.apps.${system}.default;
          packages = {
            inherit (inputs'.tinymist-dev.packages) default;
          };
          devShells = {
            # nix develop
            default = inputs'.tinymist-dev.devShells.default;
            # nix develop .#neovim
            neovim = inputs'.tinymist-dev.devShells.neovim;
            # nix develop .#unstable
            unstable = inputs'.tinymist-unstable.devShells.default;
            # nix develop .#nixvim
            nixvim = inputs'.tinymist-nixvim.devShells.default;
          };
        };
    };
}
