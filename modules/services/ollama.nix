{ pkgs, ... }:
{
  # Ollama service
  services.ollama = {
    enable = true;

    # Optional: configure listening address/port
    host = "0.0.0.0";
    port = 11434;
  };

  # Add Ollama CLI to system packages
  environment.systemPackages = with pkgs; [
    ollama
    cudatoolkit
  ];
}

