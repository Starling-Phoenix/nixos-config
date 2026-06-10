{ pkgs, lib, ... } : {

  environment.systemPackages = with pkgs; [
    opencode
  ];

  programs.bash.shellAliases = {
#    opencode = "ollama launch opencode --model qwen3:8b";
  };

}

