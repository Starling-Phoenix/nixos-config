{ config, pkgs, ... }: {
  programs.hyprland.enable = true;
  services.seatd.enable = true;
  programs.xwayland.enable = true;
  environment.systemPackages = with pkgs; [
    hyprland
    hyprpaper
    waybar
  ];
}
