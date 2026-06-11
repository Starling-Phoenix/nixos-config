{ config, lib, pkgs, ... }:
with lib;
let
  cfg = config.services.adguardhome-container;
in {
  options.services.adguardhome-container = {
    enable = mkEnableOption "AdGuard Home DNS sinkhole";

    port = mkOption {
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
      mutableSettings = true;
      settings = {
        bind_host = "0.0.0.0";
        bind_port = cfg.adminPort;
        dns.bind_host = "0.0.0.0";
        dns.port = cfg.port;
        dhcp.enabled = false;
        filtering.enabled = true;
        filters = [
          {
            enabled = true;
            url = "https://raw.githubusercontent.com/StevenBlack/hosts/master/hosts";
            name = "StevenBlack Unified";
            id = 1;
          }
        ];
        user_rules = [];
      };
    };

    networking.firewall.allowedTCPPorts = [ cfg.adminPort ];
    networking.firewall.allowedUDPPorts = [ cfg.port ];
  };
}
