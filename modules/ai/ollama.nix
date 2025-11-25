{ config, pkgs, lib, ... }:

{
  services.ollama = {
    enable = true;
    acceleration = "cuda";
  };

  environment.systemPackages = with pkgs; [
    ollama
    python3
    (python3Packages.flask)
    nodejs
    electron
  ];

}

