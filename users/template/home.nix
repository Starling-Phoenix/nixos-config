{ config, pkgs, home-manager, ... }: {
  home.username = "<your-user>";  # Replace with your actual username
  home.homeDirectory = "/home/<your-user>";

  home.stateVersion = "24.05"; # Match your NixOS version

  programs.home-manager.enable = true;

  home.packages = with pkgs; [
    git
    neovim
    htop
  ];
}

