{ ... }:
{
  services.xserver = {
    enable = true;
    xkb.layout = "us";
  };

  services = {
    displayManager.gdm.enable = true;
    desktopManager.gnome.enable = true;
  };
 services.printing.enable = true;
}

