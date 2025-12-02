{ config, lib, pkgs, ... }:{
  imports = [
    <nixos-wsl/modules>
    ../../modules/wsl/link-home.nix
  ];

  wsl.enable = true;
  wsl.defaultUser = "star";
  system.stateVersion = "24.11"; 
}
