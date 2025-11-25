{ config, pkgs, ... }: {
  networking.hostName = "dual";

  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;

  #boot.loader.grub = {
  #  enable = true;
  # device = "/dev/nvme0n1p1";
  # useOSProber = true;
  #};

  fileSystems."/mnt/shared" = {
    device = "/dev/nvme0n1p3";
    fsType = "ntfs";
    options = [ "defaults" "uid=1000" "gid100" ];
  };

  users.users.synthia = {
    isNormalUser = true;
    extraGroups = [ "wheel" "networkmanager" "docker" ];
   # shell = pkgs.zsh;
  };
}
