{ lib, ... }: {
  config.system.defaults.".GlobalPreferences" =
    lib.mapAttrs (_: lib.mkDefault)
      {
        "com.apple.mouse.scaling" = null;
        "com.apple.sound.beep.sound" = null;
      };
}
