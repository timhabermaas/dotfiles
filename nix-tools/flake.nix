{
  inputs.nixpkgs.url = "https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/*";
  inputs.helix = {
    url = "github:helix-editor/helix";
    # If this ever breaks due to helix using some feature from nixos-unstable, remove it
    inputs.nixpkgs.follows = "nixpkgs";
  };
  inputs.nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";

  outputs = { nixpkgs, helix, nixpkgs-unstable, ... }:
    let pkgs = nixpkgs.legacyPackages.aarch64-darwin;
    in {
      packages.aarch64-darwin.default = pkgs.buildEnv {
        name = "global-tools";
        paths = with pkgs; [
          age
          pi-coding-agent
          jujutsu
          nixpkgs-unstable.legacyPackages.aarch64-darwin.llama-cpp
          devenv direnv
          jjui
          helix.packages.aarch64-darwin.default
        ];
      };
    };
 }
