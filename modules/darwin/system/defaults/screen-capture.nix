{ lib, ... }: {
  config.system.defaults.screencapture = lib.mapAttrs (_: lib.mkDefault) {
    disable-shadow = false;
    location = null;
    include-date = true;
    show-thumbnail = false;
    target = "file";
    type = "png";
  };
}
