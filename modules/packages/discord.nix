{ config, pkgs, ... }:

{
  # Install Discord
  environment.systemPackages = with pkgs; [
    discord
  ];

  # Optional: enable hardware acceleration flags
  # (Discord is an Electron app, so these help with video quality)
  environment.etc."discord-flags.conf".text = ''
    --enable-features=VaapiVideoDecoder
    --ignore-gpu-blocklist
  '';

  # Optional: if you want Discord to use system-wide electron flags
  environment.variables = {
    DISCORD_ENABLE_HW_ACCELERATION = "1";
  };
  nixpkgs.config.packageOverrides = pkgs: { 
    discord = pkgs.discord.override { 
      commandLineArgs = [ "--enable-features=UseOzonePlatform" "--ozone-platform=wayland" ]; 
    };
  };
}

