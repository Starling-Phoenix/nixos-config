{ config, pkgs, ... }: {
  imports = [
      ./../../modules/system/networking.nix
      ./../../modules/system/locale.nix
      ./../../modules/system/nix.nix
      ./hardware-configuration.nix
      ./../../modules/desktop/hypr.nix
      ./../../modules/ai/ollama.nix
      ./../../modules/extras/games/steam.nix
      ./../../modules/core/wlclip.nix
      ./../../modules/virt/docker.nix
    ];
  
  services.getty.autologinUser = "synthia";

  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  environment.systemPackages = with pkgs; [
    tofi
    neovim
    alacritty
    tmux
    firefox
    git
    htop
  ];

  system.stateVersion = "23.11"; 
}
