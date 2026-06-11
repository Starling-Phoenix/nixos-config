{ config, lib, pkgs, ... }:
with lib;
let
  cfg = config.services.adguardhome-container;
in {
  options.services.adguardhome-container = {
    enable = mkEnableOption "AdGuard Home DNS sinkhole";

    dnsPort = mkOption {
      type = types.port;
      default = 53;
      description = "DNS port";
    };

    adminPort = mkOption {
      type = types.port;
      default = 3000;
      description = "Admin web UI port";
    };
  };

  config = mkIf cfg.enable {
    services.adguardhome = {
      enable = true;
      host = "0.0.0.0";
      port = cfg.adminPort;
      openFirewall = true;
      mutableSettings = true;
      settings = {
        dns = {
          port = cfg.dnsPort;
          bind_host = "0.0.0.0";
          bootstrap_dns = [ "1.1.1.1" "9.9.9.9" ];
          upstream_dns = [ "https://cloudflare-dns.com/dns-query" "https://dns.quad9.net/dns-query" ];
        };
        filtering = {
          enabled = true;
        };
        filters = [
          {
            enabled = true;
            url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
            name = "StevenBlack Unified";
            id = 1;
          }
        ];
      };
    };

    networking.firewall.allowedUDPPorts = [ cfg.dnsPort ];
  };
}
