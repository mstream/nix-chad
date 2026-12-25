_: {
  nix.gc = {
    automatic = true;
    interval = {
      Hour = 3;
      Minute = 0;
    };
    options = "--delete-older-than 28d";
  };
}
