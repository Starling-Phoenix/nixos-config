{ pkgs, lib, config, ... }:
let
  ollama-cuda-bin = pkgs.stdenv.mkDerivation {
    name = "ollama-cuda-bin";
    version = "0.30.5";
    src = pkgs.fetchurl {
      url = "https://github.com/ollama/ollama/releases/download/v0.30.5/ollama-linux-amd64.tar.zst";
      hash = "sha256-1dk8jmwcvvlnm3indf57y2sr21z47raiyag28bvx0673p7wh9l9n=";
    };
    nativeBuildInputs = [ pkgs.zstd ];
    sourceRoot = ".";
    unpackPhase = ''
      zstd -d < $src | tar xf -
    '';
    installPhase = ''
      install -m755 -D ollama $out/bin/ollama
    '';
  };
in {
  environment.systemPackages = with pkgs; [
    ollama-cuda-bin
    cudatoolkit
  ];
}
