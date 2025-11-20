{
  description = "Starling's NixOS configuration";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  outputs = { self, nixpkgs, ... }@inputs:
    let
      system = "x86_64-linux";
    in {
      nixosConfigurations = {
        ollama = nixpkgs.lib.nixosSystem {
          inherit system;
          modules = [
            ./hosts/ollama/configuration.nix
          ];
        };
      };
    };
}

