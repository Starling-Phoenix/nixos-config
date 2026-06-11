{ config, lib, pkgs, ... }:{
  imports =
    [
      ./wsl.nix
      ../../modules/neovim/neovim.nix
      ../../modules/packages/fonts.nix
      ../../modules/system/shell.nix
      ../../modules/system/nix.nix
      ../../modules/dev-tools/python.nix
      ../../modules/terminal/utils/git.nix
      ../../modules/dev-tools/rust.nix
      ../../modules/starship/starship.nix
    ];
}
