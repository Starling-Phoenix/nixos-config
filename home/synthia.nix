{ config, pkgs, ... }: {


  home.stateVersion = "25.05"; # Please read the comment before changing.

  home.username = "synthia";
  home.homeDirectory = "/home/synthia";

  programs.zsh.enable = true;
  programs.git = {
    enable = true;
    userName = "synthia";
    userEmail = "pwaccounts@starling-phoenix.ca";
    extraConfig = {
      init.defaultBranch = "main";
    };
  };

  home.packages = with pkgs; [
   firefox
   neovim
   git
  ];

}
