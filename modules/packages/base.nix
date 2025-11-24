{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;

  environment.systemPackages = with pkgs; [
    neovim
    git
    tree
    btop
  ];

  programs.firefox.enable = true;
}

