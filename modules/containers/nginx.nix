{ config, lib, pkgs, ... }:
with lib;
let
  cfg = config.services.nginx-container;
  vhost = {
    locations."/" = {
      proxyPass = "http://127.0.0.1:3000";
      proxyWebsockets = true;
    };
  } // lib.optionalAttrs cfg.useACME {
    enableACME = true;
    forceSSL = true;
  };
in {
  options.services.nginx-container = {
    enable = mkEnableOption "nginx reverse proxy";

    domain = mkOption {
      type = types.str;
      default = config.networking.hostName;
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

    useACME = mkOption {
      type = types.bool;
      default = false;
      description = "Enable automatic ACME/Let's Encrypt SSL certs";
    };
  };

  config = mkIf cfg.enable {
    services.nginx = {
      enable = true;
      recommendedProxySettings = true;
      recommendedTlsSettings = cfg.useACME;
      recommendedOptimisation = true;
      recommendedGzipSettings = true;
      virtualHosts."${cfg.domain}" = vhost;
    };

    security.acme = lib.mkIf cfg.useACME {
      acceptTerms = true;
      defaults.email = "admin@${cfg.domain}";
    };

    networking.firewall.allowedTCPPorts = [ cfg.httpPort cfg.httpsPort ];
  };
}
