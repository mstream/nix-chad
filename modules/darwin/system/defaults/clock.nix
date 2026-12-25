{ lib, ... }: {
  config.system.defaults.menuExtraClock =
    lib.mapAttrs (_: lib.mkDefault)
      {
        FlashDateSeparators = false;
        IsAnalog = false;
        Show24Hour = true;
        ShowAMPM = null;
        ShowDayOfMonth = true;
        ShowDayOfWeek = true;
        ShowDate = 0;
        ShowSeconds = false;
      };
}
