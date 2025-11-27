{ config, pkgs, ... }:
{
  imports =
    [ 
      ./hardware-configuration.nix
      ../../modules/system/networking.nix
      ../../modules/system/locale.nix
      ../../modules/system/nix.nix
      ../../modules/desktop/xkb.nix
      ../../modules/desktop/hypr.nix
      ../../modules/core/wlclip.nix
      ../../modules/ai/ollama.nix
      ../../modules/extras/games/steam.nix
      ../../modules/virt/docker.nix
    ];
  
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "dual"; 

  services.pulseaudio.enable = false;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  users.users.star = {
    isNormalUser = true;
    description = "star";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    
    ];
  };

  programs.firefox.enable = true;

  environment.systemPackages = with pkgs; [
    tofi
    neovim
    alacritty
    tmux
    firefox
    git
    htop
  ];

  services.openssh.enable = true;

  system.stateVersion = "24.11"; 

}
