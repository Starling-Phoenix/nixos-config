{ config, pkgs, ... }:
{
  imports =
    [ 
      ./hardware-configuration.nix
      ../../modules/system/networking.nix
      ../../modules/system/locale.nix
      ../../modules/system/nix.nix
      ../../modules/system/shell.nix
      ../../modules/desktop/xkb.nix
      ../../modules/desktop/hypr.nix
      ../../modules/desktop/wlclip.nix
      ../../modules/packages/base.nix
      ../../modules/audio/audio.nix
      ../../modules/services/openssh.nix
      ../../modules/ai/ollama.nix
      ../../modules/extras/games/steam.nix
      ../../modules/virt/docker.nix
    ];
  
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  networking.hostName = "dual"; 

  users.users.star = {
    isNormalUser = true;
    description = "star";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
    
    ];
  };

  system.stateVersion = "24.11"; 

}
