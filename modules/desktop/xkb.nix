{ ... }:
{
  services.xserver = {
    enable = true;
    xkb.layout = "us";
  };

  services.printing.enable = true;
}

