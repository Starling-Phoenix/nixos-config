{ pkgs, ... }:
{
  environment.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/.nixos-config";
    # you can add more aliases here
    # e.g. update = "nix flake update";
  };
}

