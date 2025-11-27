{ config, pkgs, ... }: {
  # Install Neovim
  environment.systemPackages = with pkgs; [
    neovim
    tmux
  ];

  # Configure Neovim with some basics
  programs.neovim = {
    enable = true;
  };
}

