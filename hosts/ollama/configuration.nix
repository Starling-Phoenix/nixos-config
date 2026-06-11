{ config, pkgs, ... }:{
  imports = [
    ./hardware-configuration.nix
    ./drivers.nix
    ../../modules/opencode/opencode.nix
    ../../modules/terminal/utils/ollama.nix
    ../../modules/containers/nginx.nix
    ../../modules/containers/nginx-proxymanager.nix
    ../../modules/containers/adguardhome.nix
  ];
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  networking.hostName = "nixos"; 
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
  hardware.pulseaudio.enable = false;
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
  services.xserver.displayManager.autoLogin.enable = true;
  services.xserver.displayManager.autoLogin.user = "star";
  systemd.services."getty@tty1".enable = false;
  systemd.services."autovt@tty1".enable = false;
  programs.firefox.enable = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  nixpkgs.config.allowUnfree = true;
  security.sudo.extraRules = [
    {
      groups = [ "wheel" ];
      commands = [
        {
          command = "/run/current-system/sw/bin/nixos-rebuild test*";
          options = [ "NOPASSWD" ];
        }
      ];
    }
  ];
  environment.systemPackages = with pkgs; [
    neovim
    tmux
    git
  ];
  services.openssh.enable = true;
  services.nginx-container.enable = false;
  services.nginx-proxymanager.enable = true;
  services.adguardhome-container.enable = true;
  system.stateVersion = "24.11"; 
}
