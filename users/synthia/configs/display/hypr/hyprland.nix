{config, pkgs, inputs, ...}:{
  home = {
    file = {
      ".config/hypr/hypridle.conf".source = ./hypridle.conf;
      ".config/hypr/hyprlock.conf".source = ./hyprlock.conf;
      ".config/hypr/hyprpaper.conf".source = ./hyprpaper.conf;
      ".config/hypr/hyprland.conf".source = ./hyprland.conf;
   };
  };
} 
