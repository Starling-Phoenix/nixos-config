{ pkgs, ... }:
{
  environment.systemPackages = [
    (pkgs.callPackage ../packages/opencode.nix { })
  ];

  systemd.services.opencode = {
    description = "OpenCode Service";
    after = [ "network.target" ];
    wantedBy = [ "multi-user.target" ];
    serviceConfig = {
      WorkingDirectory = "${pkgs.callPackage ../packages/opencode.nix { }}";
      ExecStart = "${pkgs.bun}/bin/bun run dev";
      Restart = "always";
    };
  };
}

