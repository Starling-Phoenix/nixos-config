{ config, pkgs, ... }: {
  home.stateVersion = "24.11";
  programs.home-manager.enable = true;

  programs.bash.enable = true;
  programs.git.enable = true;
}
