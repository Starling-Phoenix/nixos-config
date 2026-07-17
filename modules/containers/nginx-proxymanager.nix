{ config, lib, pkgs, ... }:
with lib;
let
  cfg = config.services.nginx-proxymanager;
in {
  options.services.nginx-proxymanager = {
    enable = mkEnableOption "Nginx Proxy Manager";

    httpPort = mkOption {
      type = types.port;
      default = 80;
      description = "Host HTTP port mapped to container";
    };

    httpsPort = mkOption {
      type = types.port;
      default = 443;
      description = "Host HTTPS port mapped to container";
    };

    adminPort = mkOption {
      type = types.port;
      default = 81;
      description = "Host admin UI port mapped to container";
    };

    dataDir = mkOption {
      type = types.str;
      default = "/var/lib/nginx-proxymanager";
      description = "Persistent data directory";
    };
  };

  config = mkIf cfg.enable {
    assertions = [{
      assertion = config.services.docker-container.enable;
      message = "nginx-proxymanager requires services.docker-container.enable";
    }];

    virtualisation.oci-containers.backend = "docker";

    virtualisation.oci-containers.containers.nginx-proxymanager = {
      image = "jc21/nginx-proxy-manager:latest";
      autoStart = true;
      ports = [
        "${toString cfg.httpPort}:80"
        "${toString cfg.httpsPort}:443"
        "${toString cfg.adminPort}:81"
      ];
      volumes = [
        "${cfg.dataDir}/data:/data"
        "${cfg.dataDir}/letsencrypt:/etc/letsencrypt"
      ];
    };

    networking.firewall.allowedTCPPorts = [
      cfg.httpPort cfg.httpsPort cfg.adminPort
    ];

    systemd.tmpfiles.rules = [
      "d ${cfg.dataDir}/data 0755 root root -"
      "d ${cfg.dataDir}/letsencrypt 0755 root root -"
    ];
  };
}
