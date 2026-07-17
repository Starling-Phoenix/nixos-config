{
  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixpkgs-unstable";
    xremap-flake.url = "github:xremap/nix-flake";
    nixos-hardware.url = "github:NixOS/nixos-hardware";
   # stylix.url = "github:danth/stylix";
    nixvim.url = "github:nix-community/nixvim";
    home-manager.url = "github:nix-community/home-manager";
    home-manager.inputs.nixpkgs.follows = "nixpkgs";

  };
 
  outputs = { self, nixpkgs, nixos-hardware, home-manager, ... }@inputs:
    let
      x86 = "x86_64-linux";
      lib = nixpkgs.lib;
      pkgs = nixpkgs.legacyPackages.${x86};
    in {
     nixosConfigurations = {
        specialArgs = {inherit inputs; };
	ollama = lib.nixosSystem {
          system = x86;
          modules = [
            ./hosts/ollama/configuration.nix
	    inputs.nixvim.nixosModules.default
            home-manager.nixosModules.home-manager
            ./modules/home/default.nix
            ./hosts/ollama/home.nix
          ];
        };
	
        dual = lib.nixosSystem {
          specialArgs = {inherit inputs; };
          system = x86;
	  modules = [
	    ./hosts/dual/configuration.nix
	   # inputs.stylix.nixosModules.stylix
	    inputs.nixvim.nixosModules.default
            home-manager.nixosModules.home-manager
            ./modules/home/default.nix
	    ./hosts/dual/home.nix
	  ];
	};
        
	wsl = lib.nixosSystem {
	  system = x86;
	  modules = [
	    ./hosts/wsl/configuration.nix
            home-manager.nixosModules.home-manager
            ./modules/home/default.nix
	    ./hosts/wsl/home.nix
	  ];
	};

        surface = lib.nixosSystem {
          specialArgs = {inherit inputs; };
          system = "x86_64-linux";
	  modules = [
            nixos-hardware.nixosModules.microsoft-surface-common
            ./hosts/surface/configuration.nix 
	    inputs.nixvim.nixosModules.default
            home-manager.nixosModules.home-manager
            ./modules/home/default.nix
	    ./hosts/surface/home.nix
	  ];
        };

      };
    };
}
