{ pkgs, ... } : {

  environment.systemPackages = with pkgs; [
    libarchive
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
