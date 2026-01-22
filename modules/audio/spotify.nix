{  pkgs, ... } : {

  #environment.systemPackages = with pkgs; [
  #  spotify
  #];
  environment.systemPackages = with pkgs; [
    (writeShellScriptBin "spotify" ''
      exec ${pkgs.spotify}/bin/spotify \
        --enable-features=UseOzonePlatform \
        --ozone-platform=wayland "$@"
    '')
  ];

}
