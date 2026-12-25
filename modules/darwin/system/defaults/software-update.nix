{ lib, ... }: {
  config.system.defaults.SoftwareUpdate =
    lib.mapAttrs (_: lib.mkDefault)
      {
        AutomaticallyInstallMacOSUpdates = false;
      };
}
