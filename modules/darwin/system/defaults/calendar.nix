{ lib, ... }: {
  config.system.defaults.iCal = lib.mapAttrs (_: lib.mkDefault) {
    CalendarSidebarShown = true;
    "TimeZone support enabled" = true;
    "first day of week" = "Monday";
  };
}
