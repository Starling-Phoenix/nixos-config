{config, pkgs, inputs, ...}:{
  #home.file.".config/hypr/hypridle.conf".source = ./zsh.conf;
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    #autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
    history.size = 1000;
  };
}
