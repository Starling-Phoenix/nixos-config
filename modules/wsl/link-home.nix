{ config, pkgs, lib, ... }:

let
  windowsHome = "/mnt/c/Users/pwacc";
  wslHome = "/home/nixos";
in
{
  fileSystems = {
    "${wslHome}/Documents" = {
      device = "${windowsHome}/Documents";
      options = [ "bind" ];
    };

    "${wslHome}/Downloads" = {
      device = "${windowsHome}/Downloads";
      options = [ "bind" ];
    };

    "${wslHome}/Desktop" = {
      device = "${windowsHome}/Desktop";
      options = [ "bind" ];
    };
  };
}

