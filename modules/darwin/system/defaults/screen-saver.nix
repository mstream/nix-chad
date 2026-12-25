{ lib, ... }: {
  config.system.defaults.screensaver = lib.mapAttrs (_: lib.mkDefault) {
    askForPassword = true;
    askForPasswordDelay = 5;
  };
}
