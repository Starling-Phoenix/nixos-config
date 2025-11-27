{ config, pkgs, ... }: {
  # Install Rust and essential development tools
  environment.systemPackages = with pkgs; [
    rustc    # Rust compiler
    cargo    # Package manager & build system
    rust-analyzer  # LSP for Rust development
    clippy   # Rust linting tool
    rustfmt  # Code formatting tool
  ];
}

