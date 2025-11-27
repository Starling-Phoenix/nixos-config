{ config, lib, pkgs, ... }:{
  imports = [
    <nixos-wsl/modules>
    ../../modules/wsl/link-home.nix
  ];

  wsl.enable = true;
  wsl.defaultUser = "nixos";
  system.stateVersion = "24.11"; 
}
