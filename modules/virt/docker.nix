{ config, pkgs, lib, ... }:

{
  # Enable Docker service
  virtualisation.docker.enable = true;

  # Optional: Allow non-root users to use Docker (replace "your-user" with your username)
  users.groups.docker.members = [ "synthia" ];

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

