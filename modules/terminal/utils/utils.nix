{ pkgs, ... } : {

  environment.systemPackages = with pkgs; [
    fzf
    zoxide
    tldr
    bat
    eza
    fd
    duf
    ncdu
    ripgrep
    delta
    btop
    entr
    hyperfine
    aria2
    rclone
    rsync
    fastfetch
  ];

}
