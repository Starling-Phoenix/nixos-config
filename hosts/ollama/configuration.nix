{ config, pkgs, ... }:{
  imports =
    [ # Include the results of the hardware scan.
      ./hardware-configuration.nix
      ./drivers.nix
      ../../modules/audio/audio.nix
      ../../modules/browser/firefox.nix
      ../../modules/desktop/autologin.nix
      ../../modules/desktop/gnome.nix
      ../../modules/desktop/xkb.nix
      ../../modules/services/openssh.nix
      ../../modules/system/locale.nix
      ../../modules/system/networking.nix
      ../../modules/system/nix.nix
      ../../modules/system/shell.nix
      ../../modules/system/sysdboot.nix
      ../../modules/terminal/utils/htop.nix
      ../../modules/terminal/utils/git.nix
      ../../modules/terminal/utils/tmux.nix
      ../../modules/terminal/utils/tree.nix
      ../../modules/terminal/utils/utils.nix
    ];
  
  networking.hostName = "nixos"; # Define your hostname.
  
  users.users.star = {
    isNormalUser = true;
    description = "star";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [ ];
  };

  environment.systemPackages = with pkgs; [
    neovim
    #opencode
  ];
  system.stateVersion = "24.11"; # Did you read the comment?

}
