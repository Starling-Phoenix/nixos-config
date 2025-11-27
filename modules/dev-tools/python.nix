{ config, pkgs, ... }:

{
  # Install Python and essential tools
  environment.systemPackages = with pkgs; [
    python3
  ]; 
}

