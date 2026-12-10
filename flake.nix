{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/9215894a320ddc5c43b6bae70a5aee66b7fe061a"; # github:nixos/nixpkgs/nixpkgs-unstable
    flake-parts = {
      url = "github:hercules-ci/flake-parts";
      inputs.nixpkgs-lib.follows = "nixpkgs";
    };
  };

  outputs =
    inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; } {
      systems = [ "x86_64-linux" ];

      perSystem =
        { pkgs, ... }:
        let
          gp = pkgs.godotPackages_4_7;
          GODOT = gp.godot;
          FIXED_GODOT = GODOT.overrideAttrs (oldAttrs: {
            patches = [
              ./patches/godot-4.7-windowless-headless.patch
            ];
          });

          nativeBuildInputs = [
            FIXED_GODOT # Godot game engine
            pkgs.nixfmt # Nix formatter
            pkgs.nil # Nix LSP
            pkgs.just # Just task runner
          ];

          buildInputs = [ ];
        in
        {
          devShells.default = pkgs.mkShell {
            inherit buildInputs nativeBuildInputs;
          };
        };
    };
}
