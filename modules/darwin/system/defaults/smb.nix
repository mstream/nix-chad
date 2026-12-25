{ lib, ... }: {
  config.system.defaults.smb = lib.mapAttrs (_: lib.mkDefault) {
    NetBIOSName = null;
    ServerDescription = null;
  };
}
