{ config, pkgs, inputs, ... }:{
  imports = [
    ./configs
    ./configs/terminal/emulators/alacritty/alacritty.nix
  ];
  users.users.synthia = {
    isNormalUser = true;
    description = "Synthia";
    shell = pkgs.zsh;
    extraGroups = [ 
      "audio"
      "networkmanager" 
      "wheel"
    ];
   openssh.authorizedKeys.keyFiles = [ ./../../../.config/ssh/Synthia.pub ];
  };
  services.getty.autologinUser = "synthia";
}

