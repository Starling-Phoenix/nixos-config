{
  description = "NixOS config (WSL + others)";
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixos-wsl = {
      url = "github:nix-community/NixOS-WSL";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim.url = "github:nix-community/nixvim";
    nixos-hardware.url = "github:NixOS/nixos-hardware";
  };
  outputs = { self, nixpkgs, nixos-wsl, home-manager, nixvim, nixos-hardware, ... }@inputs:
    let
      system = "x86_64-linux";
      lib = nixpkgs.lib;
    in
    {
      nixosConfigurations = {
        ollama = lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/ollama/configuration.nix
            inputs.nixvim.nixosModules.default
            home-manager.nixosModules.home-manager
            ./modules/home/default.nix
            ./hosts/ollama/home.nix
          ];
        };
        dual = lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/dual/configuration.nix
            inputs.nixvim.nixosModules.default
            home-manager.nixosModules.home-manager
            ./modules/home/default.nix
            ./hosts/dual/home.nix
          ];
        };
        surface = lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            nixos-hardware.nixosModules.microsoft-surface-common
            ./hosts/surface/configuration.nix
            inputs.nixvim.nixosModules.default
           # home-manager.nixosModules.home-manager
           # ./modules/home/default.nix
           # ./hosts/surface/home.nix
          ];
        };
        wsl = lib.nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            nixos-wsl.nixosModules.default
            ./hosts/wsl/configuration.nix
          ];
        };
      };
    };
}
