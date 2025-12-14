{config, pkgs, inputs, ...}:{
  imports = [
    ./configs/display/hypr/hyprland.nix
    ./configs/terminal/shells/zsh/zsh.nix
    ./configs/terminal/prompts/starship/starship.nix
  ];
  home = {
    username = "synthia";
    homeDirectory = "/home/synthia";
    stateVersion = "24.05";
    packages = with pkgs; [
      alsa-utils
      pavucontrol
      playerctl
      eww
      firefox
      gparted
      lf
      neovim
      nerd-fonts.fira-code
      tmux
      tofi
      vlc
    ];
    file = {
      ".ncpamixer.conf".source = ./configs/audio/.ncpamixer.conf;
      ".config/eww/eww.yuck".source = ./configs/display/eww/eww.yuck;
      #".config/nushell/config.nu".source = ./configs/terminal/shells/nushell/config.nu;
      #".config/nushell/env.nu".source = ./configs/terminal/shells/nushell/env.nu;
      ".config/kitty/kitty.conf".source = ./configs/terminal/emulators/kitty/kitty.conf;
      ".bashrc".source = ./configs/terminal/shells/bash/.bashrc;
      ".bash_profile".source = ./configs/terminal/shells/bash/.bash_profile;
    };
  };
  programs = {
    home-manager.enable = true;
    git = {
      enable = true;
      userName = "Starling-Phoenix";
      userEmail = "pwaccounts@starling-phoenix.ca";
      extraConfig = {
        init.defaultBranch = "main";
        #safe.directory = "/etc/nixos";
      };
      #includes = [ { path = "./Configs/Git/.gitconfig.local"; } ];
    };
  };
}
