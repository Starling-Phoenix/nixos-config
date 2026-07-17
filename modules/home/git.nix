{
  programs.git = {
    enable = true;
    settings = {
      user.name = "star";
      user.email = "star@starlingphoenix.com";
      init.defaultBranch = "main";
      pull.rebase = true;
      push.autoSetupRemote = true;
    };
  };
}
