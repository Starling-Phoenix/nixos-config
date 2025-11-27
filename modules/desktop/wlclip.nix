{ config, lib, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    wl-clipboard  # For Wayland clipboard support
  ];

  # Ensure clipboard utilities are accessible
  programs.command-not-found.enable = true;
}

