{ lib, ... }: {
  config.system.defaults.LaunchServices =
    lib.mapAttrs (_: lib.mkDefault)
      {
        LSQuarantine = false;
      };
}
