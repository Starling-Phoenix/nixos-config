{ pkgs, ... }: {
  home.packages = [ pkgs.rustdesk-flutter ];

  xdg.configFile."rustdesk/RustDesk.toml".text = ''
    [options]
    rendezvous_server = "10.0.0.10"
    relay_server = "10.0.0.10"
    key = "_"
  '';

  xdg.configFile."autostart/rustdesk.desktop".text = ''
    [Desktop Entry]
    Type=Application
    Name=RustDesk
    Exec=rustdesk
    Terminal=false
    X-GNOME-Autostart-enabled=true
  '';
}
