{ config, lib, pkgs, ... }:
with lib;
let
  cfg = config.services.nginx-container;
in {
  options.services.nginx-container = {
    enable = mkEnableOption "nginx reverse proxy";

    domain = mkOption {
      type = types.str;
      default = "example.com";
      description = "Primary domain for the proxy";
    };

    httpPort = mkOption {
      type = types.port;
      default = 80;
    };

    httpsPort = mkOption {
      type = types.port;
      default = 443;
    };
  };

  config = mkIf cfg.enable {
    services.nginx = {
      enable = true;
      recommendedProxySettings = true;
      recommendedTlsSettings = true;
      recommendedOptimisation = true;
      recommendedGzipSettings = true;

      virtualHosts."${cfg.domain}" = {
        enableACME = true;
        forceSSL = true;
        locations."/" = {
          proxyPass = "http://127.0.0.1:3000";
          proxyWebsockets = true;
        };
      };
    };

    security.acme = {
      acceptTerms = true;
      defaults.email = "admin@${cfg.domain}";
    };

    networking.firewall.allowedTCPPorts = [ cfg.httpPort cfg.httpsPort ];
  };
}
