{ pkgs, ... }:
let
  ollama-cuda = pkgs.stdenv.mkDerivation {
    name = "ollama-cuda-bin";
    version = "0.30.5";
    src = pkgs.fetchurl {
      url = "https://github.com/ollama/ollama/releases/download/v0.30.5/ollama-linux-amd64.tar.zst";
      hash = "sha256-NtEE+bnjGND3QuIpH1U+5AeRtfCnuGbjqJbuzXiVaLY=";
    };
    nativeBuildInputs = [ pkgs.zstd pkgs.autoPatchelfHook ];
    buildInputs = [
      pkgs.stdenv.cc.cc.lib
      pkgs.zlib
      pkgs.openssl
      pkgs.vulkan-loader
    ];
    runtimeDependencies = [
      pkgs.linuxPackages.nvidiaPackages.legacy_580
      pkgs.vulkan-loader
    ];
    autoPatchelfIgnoreMissingDeps = [ "libcuda.so.1" ];
    sourceRoot = ".";
    unpackPhase = ''
      zstd -d < $src | tar xf -
    '';
    installPhase = ''
      mkdir -p $out/bin $out/lib
      install -m755 bin/ollama $out/bin/ollama
      cp -r lib/ollama $out/lib/ollama
    '';
  };
in {
  environment.systemPackages = [ ollama-cuda ];

  systemd.services.ollama = {
    description = "Ollama LLM server";
    wantedBy = [ "multi-user.target" ];
    after = [ "network.target" "nvidia-persistenced.service" ];
    serviceConfig = {
      ExecStart = "${ollama-cuda}/bin/ollama serve";
      Restart = "on-failure";
      RestartSec = 5;
      User = "star";
      Group = "users";
      Environment = [
        "OLLAMA_HOST=127.0.0.1:11434"
        "OLLAMA_VULKAN=true"
        "OLLAMA_KEEP_ALIVE=5m"
        "HOME=/home/star"
      ];
    };
  };
}
