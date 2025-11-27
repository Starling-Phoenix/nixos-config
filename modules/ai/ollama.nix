{ config, pkgs, ... }: {
  environment.systemPackages = with pkgs; [
    ollama
    (pkgs.ollama.override { acceleration = "cuda"; })
    python3
    (python3Packages.flask)
    nodejs
    electron
  ];

  services.ollama = {
    enable = true;
    acceleration = "cuda";
  };
}
