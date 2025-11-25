{
  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { self, nixpkgs, home-manager, ... }@inputs:
    let
      x86 = "x86_64-linux";
      lib = nixpkgs.lib;
      pkgs = nixpkgs.legacyPackages.${x86};
    in {
     nixosConfigurations = {
        ollama = lib.nixosSystem {
          system = x86;
          modules = [
            ./hosts/ollama/configuration.nix
          ];
        };
	
        dual = lib.nixosSystem {
	  system = x86;
	  modules = [
	    ./hosts/dual/configuration.nix
	    ./hosts/dual/dual.nix
	  ];
	};
      };

    homeConfigurations = {
        synthia = home-manager.lib.homeManagerConfiguration {
	  inherit pkgs;
	  modules = [
	    ./home/synthia.nix
	  ];
        };
      };
    };
}
