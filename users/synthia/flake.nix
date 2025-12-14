{
  inputs = {
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };
  outputs = { self, nixpkgs, home-manager, ... } @ inputs:
  let
    lib = nixpkgs.lib;
    pkgs = nixpkgs.legacyPackages."x86_64-linux";
  in { 
    imports = [
      inputs.home-manager.nixosModules.default
    ];
    home-manager = {
      extraSpecialArgs = {inherit inputs;};
      users."synthia" = import ./home.nix;
    };
    homeConfigurations = {
      synthia = home-manager.lib.homeManagerConfiguration {
        inherit pkgs;
	modules = [
	  ./home.nix
	  #./Configs/Display-Manager/hypr/hyprland.nix
	];
      };
    };
  };
}

#nix-channel --add https://github/
