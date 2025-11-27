{ config, lib, pkgs, ... }:

with lib; {
  options.starship = {
    enable = mkOption {
      type = types.bool;
      default = true;
    };
  };

  config = mkIf config.starship.enable {
    environment.systemPackages = with pkgs; [ starship ];
    programs.bash.interactiveShellInit = ''
      eval "$(starship init bash)"
    '';
  };
}

