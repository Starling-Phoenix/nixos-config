{ config, lib, pkgs, ... }:
with lib;
let
  cfg = config.services.docker-container;
in {
  options.services.docker-container = {
    enable = mkEnableOption "Docker daemon";

    extraPackages = mkOption {
      type = types.listOf types.package;
      default = with pkgs; [ docker-compose ];
      description = "Extra Docker-related packages";
    };
  };

  config = mkIf cfg.enable {
    virtualisation.docker.enable = true;

    users.groups.docker.members = [ "star" ];

    environment.systemPackages = with pkgs; [
      docker
    ] ++ cfg.extraPackages;

    systemd.services.docker = {
      description = "Docker Daemon";
      after = [ "network.target" ];
      wantedBy = [ "multi-user.target" ];
      serviceConfig = {
        Restart = "always";
      };
    };
  };
}
