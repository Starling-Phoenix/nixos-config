{ config, lib, pkgs, ... }:{
  imports =
    [
      ./wsl.nix
      <home-manager/nixos>	
      ../../modules/neovim/neovim.nix
      ../../modules/dev-tools/python.nix
      ../../modules/dev-tools/git.nix
      ../../modules/dev-tools/rust.nix
      ../../modules/ai/ollama.nix
      ../../modules/starship/starship.nix
    ];


  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
}
