{ pkgs, ... }:
let
  ollama-cuda = pkgs.stdenv.mkDerivation {
    name = "ollama-cuda-bin";
    version = "0.30.5";
    src = pkgs.fetchurl {
      url = "https://github.com/ollama/ollama/releases/download/v0.30.5/ollama-linux-amd64.tar.zst";
      hash = "sha256-NtEE+bnjGND3QuIpH1U+5AeRtfCnuGbjqJbuzXiVaLY=";
    };
    nativeBuildInputs = [ pkgs.zstd pkgs.patchelf pkgs.binutils ];
    buildInputs = [ pkgs.stdenv.cc.cc.lib ];
    sourceRoot = ".";
    unpackPhase = ''
      zstd -d < $src | tar xf -
    '';
    installPhase = ''
      mkdir -p $out/bin $out/lib
      install -m755 bin/ollama $out/bin/ollama
      cp -r lib/ollama $out/lib/ollama
    '';
    fixupPhase = ''
      rpath="$out/lib/ollama/cuda_v13:$out/lib/ollama/cuda_v12:$out/lib/ollama:/run/opengl-driver/lib:${pkgs.stdenv.cc.cc.lib}/lib"
      interp="$(cat $NIX_CC/nix-support/dynamic-linker)"
      for f in $(find $out -type f); do
        if [ -f "$f" ] && readelf -h "$f" 2>/dev/null | grep -q 'EXEC\|DYN'; then
          patchelf --set-rpath "$rpath" "$f"
        fi
        if [ -f "$f" ] && readelf -h "$f" 2>/dev/null | grep -q 'EXEC'; then
          patchelf --set-interpreter "$interp" "$f"
        fi
      done
    '';
  };
in {
  environment.systemPackages = [
    ollama-cuda
  ];
}
