{ lib, ... }: {
  config.system.defaults.hitoolbox = lib.mapAttrs (_: lib.mkDefault) {
    AppleFnUsageType = "Do Nothing";
  };
}
