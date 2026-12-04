{
  inputs.nixpkgs.url = "https://flakehub.com/f/DeterminateSystems/nixpkgs-weekly/*";
  inputs.helix = {
    url = "github:helix-editor/helix";
    # If this ever breaks due to helix using some feature from nixos-unstable, remove it
    inputs.nixpkgs.follows = "nixpkgs";
  };
  inputs.llama-cpp.url = "github:ggml-org/llama.cpp/v1.1.1";

  outputs = { nixpkgs, helix, llama-cpp, ... }:
    let pkgs = nixpkgs.legacyPackages.aarch64-darwin;
    in {
      packages.aarch64-darwin.default = pkgs.buildEnv {
        name = "global-tools";
        paths = with pkgs; [
          age
          pi-coding-agent
          jujutsu
          llama-cpp.packages.aarch64-darwin.default
          devenv direnv
          jjui
          helix.packages.aarch64-darwin.default
        ];
      };
    };
 }
