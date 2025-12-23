{ config, pkgs, ... }:{
  imports =[
    ./hardware-configuration.nix
    ../../modules/system/grub.nix
    ../../modules/system/nix.nix
    ../../modules/system/networking.nix
    ../../modules/system/locale.nix
    ../../modules/system/shell.nix
    ../../modules/desktop/gnome.nix
    ../../modules/desktop/xkb.nix
    ../../modules/audio/audio.nix
    ../../modules/services/openssh.nix
    ../../modules/services/ollama.nix
#    ../../modules/services/opencode.nix
    ../../modules/browser/firefox.nix
    ../../modules/terminal/alacritty.nix
    ../../modules/terminal/editors/nvim.nix
    ../../modules/terminal/utils/git.nix
    ../../modules/terminal/utils/htop.nix
    ../../modules/terminal/utils/tmux.nix
    ../../modules/terminal/utils/tree.nix
    ../../modules/launcher/tofi.nix
    ../../modules/services/syncthing.nix
];
  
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
