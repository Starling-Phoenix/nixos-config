{ config, pkgs, ... }:
{
  imports =
    [ 
      ./hardware-configuration.nix
      ../../modules/audio/audacity.nix
      ../../modules/audio/audio.nix
      ../../modules/audio/spotify.nix
      ../../modules/system/sysdboot.nix
      ../../modules/system/networking.nix
      ../../modules/system/locale.nix
      ../../modules/system/nix.nix
      ../../modules/system/shell.nix
      ../../modules/desktop/xkb.nix
      ../../modules/desktop/hypr/hyprland.nix
      ../../modules/desktop/wlclip.nix
      ../../modules/desktop/moonlight.nix
      ../../modules/desktop/rustdesk.nix
      ../../modules/services/openssh.nix
      #../../modules/ai/ollama.nix
      ../../modules/packages/fonts.nix
      ../../modules/packages/discord.nix
      ../../modules/packages/obsidian.nix
      ../../modules/starship/starship.nix
      ../../modules/extras/games/steam.nix
      ../../modules/virt/docker.nix
      ../../modules/browser/firefox.nix
      ../../modules/terminal/alacritty.nix
      ../../modules/terminal/editors/nvim.nix
      ../../modules/terminal/utils/git.nix
      ../../modules/terminal/utils/htop.nix
      ../../modules/terminal/utils/tmux.nix
      ../../modules/terminal/utils/tree.nix
      ../../modules/terminal/utils/utils.nix
      #../../modules/video/kdenlive.nix
      ../../modules/video/obs.nix
      ../../modules/launcher/tofi.nix
      ../../modules/services/syncthing.nix
      ../../modules/dev-tools/python.nix
    ];

  networking.hostName = "dual"; 
  users.groups.loop = { };
  users.users.star = {
    isNormalUser = true;
    description = "star";
    extraGroups = [ "loop" "networkmanager" "wheel" ];
    packages = with pkgs; [
    
    ];
  };

  system.stateVersion = "24.11"; 

}
