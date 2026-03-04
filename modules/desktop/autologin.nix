{ config, pkgs, ... } : {
  services.displayManager.autoLogin.enable = true;
  services.displayManager.autoLogin.user = "star";
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;
}
