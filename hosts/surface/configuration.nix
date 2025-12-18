{config, pkgs, inputs, nixos-hardware, ...}:{
  imports = [
    ./hardware-configuration.nix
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
}
 
