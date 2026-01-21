{ config, pkgs, ... }: {
  programs.hyprland.enable = true;
  services.seatd.enable = true;
  programs.xwayland.enable = true;
  environment.systemPackages = with pkgs; [
    hypridle
    hyprland
    #hyprlock
    hyprpaper
    waybar
    brightnessctl
  ];
  stylix.image = ./neotokyo.png;
}
