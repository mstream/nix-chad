_: {
  # Launchd starts missed jobs after waking up, when the computer is in use
  launchd.daemons.nix-optimise.serviceConfig = {
    LowPriorityIO = true;
    ProcessType = "Background";
  };
  nix.optimise = {
    automatic = true;
    interval = {
      Hour = 4;
      Minute = 0;
    };
  };
}
