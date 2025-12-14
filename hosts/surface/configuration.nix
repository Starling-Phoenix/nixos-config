{config, pkgs, inputs, nixos-hardware, ...}:{
  imports = [
    ./hardware-configuration.nix
    ./../../modules/display/hypr/hyprland.nix
  ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  services.blueman.enable = true;
  hardware = {
    bluetooth.enable = true;
    bluetooth.powerOnBoot = true;
  };
  i18n.defaultLocale = "en_US.UTF-8";
  networking.hostName = "Surface";
  networking.networkmanager.enable = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;
  security.rtkit.enable = true;
  services.pipewire = {
    enable = true; # if not already enabled
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
    #jack.enable = true;
  };
  services.xserver.xkb.layout = "us";
  services.xserver.xkb.variant = "";
  system.stateVersion = "24.05";
  time.timeZone = "America/Regina";
  programs.zsh.enable = true;
  environment.systemPackages = with pkgs; [
    iptsd
    libwacom
    xf86_input_wacom
    gimp
  ];
  #boot.kernelPackages = inputs.nixos-surface.packages."x86_64-linux".linux-surface;
  boot.kernelModules = [
    "intel_ipts"
    "surface_aggregator"
    "surface_aggregator_registry"
    "surface_hid"
    "surface_hid_core"
  ];
  services.iptsd.enable = true;
}
 
