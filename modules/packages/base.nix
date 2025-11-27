{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    tree
    tofi
    neovim
    alacritty
    tmux
    firefox
    git
    htop
  ];

  programs.firefox.enable = true;
}

