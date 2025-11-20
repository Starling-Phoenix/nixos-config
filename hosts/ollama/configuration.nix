{ config, pkgs, ... }:{
  imports =[
    ./hardware-configuration.nix
  ];

  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/sda";
  boot.loader.grub.useOSProber = true;

  networking.hostName = "ollama"; 
  networking.networkmanager.enable = true;

  time.timeZone = "America/Regina";
  i18n.defaultLocale = "en_CA.UTF-8";

  services.xserver.enable = true;
  services.xserver.displayManager.gdm.enable = true;
  services.xserver.desktopManager.gnome.enable = true;
  services.xserver.xkb = {
    layout = "us";
    variant = "";
  };

  services.printing.enable = true;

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
    description = "Star";
    extraGroups = [ "networkmanager" "wheel" ];
    packages = with pkgs; [
 
    ];
  };

  programs.firefox.enable = true;

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];


  environment.systemPackages = with pkgs; [
    neovim
    git
  ];

  services.openssh.enable = true;

  system.stateVersion = "25.05";
}
