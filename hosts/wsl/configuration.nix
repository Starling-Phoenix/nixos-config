# hosts/wsl/config.nix  (or wherever this ends up)
{ config, lib, pkgs, ... }:{

  imports = [
    # NixOS-WSL module now comes from the flake input, not <nixos-wsl/modules>
    # (passed in via specialArgs in flake.nix — see note below)
  ];

  wsl.enable = true;
  wsl.defaultUser = "star";
  nix.settings.experimental-features = [ "nix-command" "flakes" ];
  networking.hostName = "wsl";
  environment.systemPackages = with pkgs; [
    neovim
    git
    opencode
  ];
  system.stateVersion = "26.05";
}
