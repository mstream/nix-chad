{ config, lib, ... }:
let
  cfg = config.chad;
in
{
  config.system.defaults.spaces = lib.mapAttrs (_: lib.mkDefault) {
    spans-displays = cfg.manageWindows.enable;
  };
}
