{config, pkgs, inputs, ...}:{
  environment.systemPackages = with pkgs; [
    brightnessctl
    hypridle
    hyprlock
    hyprpaper
    libinput
  ];
  programs ={
    hyprland = {
      enable = true;
      xwayland.enable = true;
    };
  };
}
