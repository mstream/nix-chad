{ lib, ... }: {
  config.system.defaults.controlcenter = lib.mapAttrs (_: lib.mkDefault) {
    AirDrop = true;
    BatteryShowPercentage = false;
    Bluetooth = true;
    Display = true;
    FocusModes = true;
    NowPlaying = true;
    Sound = true;
  };
}
