{ lib, ... }: {
  config.system.defaults.magicmouse = lib.mapAttrs (_: lib.mkDefault) {
    MouseButtonMode = null;
  };
}
