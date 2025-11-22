{ lib, stdenv, fetchFromGitHub, bun, nodejs }:

stdenv.mkDerivation rec {
  pname = "opencode";
  version = "unstable-2025-11-19";

  src = fetchFromGitHub {
    owner = "sst";
    repo = "opencode";
    rev = "main";   # pin a commit hash for reproducibility
    sha256 = lib.fakeSha256; # run nix build once to get the real hash
  };

  buildInputs = [ bun nodejs ];

  installPhase = ''
    mkdir -p $out
    cp -r . $out/
  '';

  meta = with lib; {
    description = "OpenCode - open source Claude Code alternative";
    homepage = "https://github.com/sst/opencode";
    license = licenses.mit;
    maintainers = [ ];
  };
}

