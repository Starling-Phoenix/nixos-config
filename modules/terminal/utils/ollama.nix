{ pkgs, ... }:
let
  ollama-cuda = pkgs.stdenv.mkDerivation {
    name = "ollama-cuda-bin";
    version = "0.30.5";
    src = pkgs.fetchurl {
      url = "https://github.com/ollama/ollama/releases/download/v0.30.5/ollama-linux-amd64.tar.zst";
      hash = "sha256-NtEE+bnjGND3QuIpH1U+5AeRtfCnuGbjqJbuzXiVaLY=";
    };
    nativeBuildInputs = [ pkgs.zstd pkgs.autoPatchelfHook pkgs.addDriverRunpath ];
    buildInputs = [ 
      pkgs.stdenv.cc.cc.lib pkgs.zlib pkgs.openssl
      pkgs.vulkan-loader
      pkgs.linuxPackages.nvidiaPackages.legacy_580
    ];
    sourceRoot = ".";
    unpackPhase = ''
      zstd -d < $src | tar xf -
    '';
    installPhase = ''
      mkdir -p $out/bin $out/lib
      install -m755 bin/ollama $out/bin/ollama
      cp -r lib/ollama $out/lib/ollama
    '';
    postFixup = ''
      patchelf --set-rpath "$out/lib/ollama/cuda_v13:$out/lib/ollama/cuda_v12:$out/lib/ollama:${pkgs.stdenv.cc.cc.lib}/lib:${pkgs.zlib}/lib:${pkgs.vulkan-loader}/lib:${pkgs.linuxPackages.nvidiaPackages.legacy_580}/lib" $out/bin/ollama
    '';
  };
in {
  environment.systemPackages = [
    ollama-cuda
  ];
}
