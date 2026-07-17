{ config, lib, pkgs, ... }:
with lib;
let
  cfg = config.my.home;
in {
  options.my.home = {
    enable = mkEnableOption "user home-manager configurations";
  };

  config = mkIf cfg.enable {
    home-manager.users.star.imports = [
      ./git.nix
      ./tmux.nix
      ./shell.nix
      ./rustdesk.nix
    ];
  };
}
