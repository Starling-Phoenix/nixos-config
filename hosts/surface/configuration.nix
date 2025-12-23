{config, pkgs, inputs, nixos-hardware, ...}:{
  imports = [
    ./hardware-configuration.nix
    ../../modules/services/bluetooth.nix
    ../../modules/system/sysdboot.nix
    ../../modules/desktop/hypr/hyprland.nix
    ../../modules/system/networking.nix
    ../../modules/system/nix.nix
    ../../modules/system/shell.nix
    ../../modules/system/locale.nix
    ../../modules/audio/audio.nix
    ../../modules/desktop/wlclip.nix
    ../../modules/desktop/xkb.nix
    ../../modules/services/openssh.nix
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
  
  networking.hostName = "Surface";
  system.stateVersion = "24.05";
  programs.zsh.enable = true;
  environment.systemPackages = with pkgs; [
    libinput
    iptsd
    libwacom
    xf86_input_wacom
    gimp 
  ];
 
  services.getty.autologinUser = "synthia";

} 
