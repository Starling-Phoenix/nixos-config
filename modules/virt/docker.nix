{ config, pkgs, lib, ... }:

{
  virtualisation.docker.enable = true;

  users.groups.docker.members = [ "star" ];

  environment.systemPackages = with pkgs; [
    docker
    docker-compose
  ];

  systemd.services.docker = {
    description = "Docker Daemon";
    after = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      Restart = "always";
    };
  };
}

