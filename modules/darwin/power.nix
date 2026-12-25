{ lib, ... }:
{
  power = {
    restartAfterFreeze = lib.mkDefault true;
    # not supported on macbook m1
    # restartAfterPowerFailure = true;
    sleep = lib.mapAttrs (_: lib.mkDefault) {
      allowSleepByPowerButton = true;
      computer = "never";
      display = 15;
      harddisk = "never";
    };
  };
}
