{ lib, ... }: {
  # Modules hidden from the menu bar remain accessible in Control Center.
  config.system.defaults.controlcenter = lib.mapAttrs (_: lib.mkDefault) {
    AirDrop = false;
    BatteryShowPercentage = false;
    Bluetooth = false;
    Display = false;
    FocusModes = false;
    NowPlaying = false;
    Sound = false;
  };
}
