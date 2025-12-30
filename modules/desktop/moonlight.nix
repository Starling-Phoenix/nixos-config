{ config, lib, pkgs, ... } : {
    services.sunshine = {
    enable = true;
    autoStart = true;
    capSysAdmin = true;
    openFirewall = true;
  };
  environment.systemPackages = with pkgs; [
    
    pkgs.moonlight-qt
  ];
}
