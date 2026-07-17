{ config, pkgs, ... }:{
  imports = [
    ./hardware-configuration.nix
    ./drivers.nix
    ../../modules/opencode/opencode.nix
    ../../modules/terminal/utils/ollama.nix
    ../../modules/containers/nginx.nix
    ../../modules/containers/nginx-proxymanager.nix
    ../../modules/containers/adguardhome.nix
    ../../modules/containers/homeassistant.nix
    ../../modules/system/sysdboot.nix
    ../../modules/system/networking.nix
    ../../modules/system/locale.nix
    ../../modules/system/nix.nix
    ../../modules/desktop/xkb.nix
    ../../modules/desktop/gnome.nix
    ../../modules/desktop/autologin.nix
    ../../modules/audio/audio.nix
    ../../modules/browser/firefox.nix
    ../../modules/services/openssh.nix
    ../../modules/terminal/utils/git.nix
    ../../modules/terminal/utils/tmux.nix
    ../../modules/terminal/editors/nvim.nix
    ../../modules/virt/docker.nix
  ];
  networking.hostName = "nixos";
  environment.systemPackages = with pkgs; [ rustdesk-flutter ];
  users.users.star = {
    isNormalUser = true;
    description = "star";
    extraGroups = [ "docker" "networkmanager" "wheel" ];
  };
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
  services.nginx-container.enable = false;
  services.docker-container.enable = true;
  services.rustdesk-server = {
    enable = true;
    openFirewall = true;
    signal = {
      relayHosts = [ "10.0.0.10" ];
      extraArgs = [ "-k" "_" ];
    };
    relay.extraArgs = [ "-k" "_" ];
  };
  nixpkgs.config.allowUnfree = true;
  services.nginx-proxymanager.enable = true;
  services.adguardhome-container.enable = true;
  services.homeassistant.enable = true;
  system.stateVersion = "24.11";
}
