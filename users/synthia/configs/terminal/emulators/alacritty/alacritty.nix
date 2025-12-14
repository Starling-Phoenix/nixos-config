{config, pkgs, inputs, ...}:{
  #home.file.".config/alacritty.toml".source = ./alacritty.toml;
  environment.systemPackages = [
    pkgs.alacritty
  ];
}
