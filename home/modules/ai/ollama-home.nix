{ config, pkgs, lib, ... }:

{
  options = {
    programs.ollama.enable = lib.mkEnableOption "Ollama user configuration";
  };

  config = lib.mkIf config.programs.ollama.enable {
    home.packages = [ pkgs.ollama ];

    xdg.configFile."ollama/config.toml".text = ''
      [settings]
      model_path = "$HOME/.ollama/models"
    '';
  };
}

