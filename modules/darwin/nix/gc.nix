_: {
  # Launchd starts missed jobs after waking up, when the computer is in use
  launchd.daemons.nix-gc.serviceConfig = {
    LowPriorityIO = true;
    ProcessType = "Background";
  };
  nix.gc = {
    automatic = true;
    interval = {
      Hour = 3;
      Minute = 0;
    };
    options = "--delete-older-than 28d";
  };
}
