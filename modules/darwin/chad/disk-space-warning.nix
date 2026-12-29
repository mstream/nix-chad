{ lib, ... }:
{
  options = {
    chad.diskSpaceWarning = {
      criticalBelowGB = lib.mkOption {
        type = lib.types.ints.positive;
        default = 20;
        example = 10;
        description = ''
          Amount of free disk space, in gigabytes, below which a critical
          notification is shown, even if a regular warning has been shown
          recently.
        '';
      };
      enable = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = ''
          Check free disk space every hour and show a notification when it is
          running low. Each kind of notification is shown at most once a day.
          Nothing is ever deleted.
        '';
      };
      warnBelowGB = lib.mkOption {
        type = lib.types.ints.positive;
        default = 40;
        example = 60;
        description = ''
          Amount of free disk space, in gigabytes, below which a warning
          notification is shown.
        '';
      };
    };
  };
}
