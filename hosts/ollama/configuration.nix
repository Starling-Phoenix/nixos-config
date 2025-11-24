{ config, pkgs, ... }:{
  imports =[
    ./hardware-configuration.nix
    ../../modules/system/boot.nix
    ../../modules/system/nix.nix
    ../../modules/system/networking.nix
    ../../modules/system/locale.nix
    ../../modules/system/shell.nix
    ../../modules/desktop/gnome.nix
    ../../modules/audio/audio.nix
    ../../modules/packages/base.nix
    ../../modules/services/openssh.nix
    ../../modules/services/ollama.nix
#    ../../modules/services/opencode.nix
  ];
  
  nixpkgs.config.allowUnfree = true;
  networking.hostName = "ollama"; 

  users.users.star = {
    isNormalUser = true;
    description = "Star";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
 
    ];
  };

  system.stateVersion = "25.05";

  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    modesetting.enable = true;
    nvidiaPersistenced = true;
    powerManagement.enable = false;
    open = false; # use proprietary driver
};


}
