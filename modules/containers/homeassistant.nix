{ config, lib, pkgs, ... }:
with lib;
let
  cfg = config.services.homeassistant;
in {
  options.services.homeassistant = {
    enable = mkEnableOption "Home Assistant";

    configDir = mkOption {
      type = types.str;
      default = "/var/lib/homeassistant";
      description = "Persistent configuration directory";
    };
  };

  config = mkIf cfg.enable {
    assertions = [{
      assertion = config.services.docker-container.enable;
      message = "Home Assistant requires services.docker-container.enable";
    }];

    virtualisation.oci-containers.backend = "docker";

    virtualisation.oci-containers.containers.homeassistant = {
      image = "ghcr.io/home-assistant/home-assistant:stable";
      autoStart = true;
      extraOptions = [
        "--network=host"
        "--privileged"
      ];
      volumes = [
        "${cfg.configDir}:/config"
        "/etc/localtime:/etc/localtime:ro"
      ];
      environment = {
        TZ = config.time.timeZone;
      };
    };

    networking.firewall.allowedTCPPorts = [ 8123 ];

    systemd.tmpfiles.rules = [
      "d ${cfg.configDir} 0755 root root -"
    ];
  };
}
