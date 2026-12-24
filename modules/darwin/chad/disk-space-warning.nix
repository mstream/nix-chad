{ chadLib, config, ... }:
let
  cfg = config.chad.diskSpaceWarning;
in
{
  config = {
    assertions = [
      {
        assertion = cfg.criticalBelowGB < cfg.warnBelowGB;
        message = ''
          chad.diskSpaceWarning.criticalBelowGB has to be lower than
          chad.diskSpaceWarning.warnBelowGB.
        '';
      }
    ];
  };

  options = with chadLib.options; {
    chad.diskSpaceWarning = {
      criticalBelowGB = mkOption {
        type = with chadLib.types; ints.positive;
        default = 10;
        example = 5;
        description = ''
          Amount of free disk space, in gigabytes, below which a critical
          notification is shown, even if a regular warning has been shown
          recently.
        '';
      };
      enable = mkOption {
        type = with chadLib.types; bool;
        default = true;
        description = ''
          Check free disk space every hour and show a notification when it is
          running low. Each kind of notification is shown at most once a day.
          Nothing is ever deleted.
        '';
      };
      warnBelowGB = mkOption {
        type = with chadLib.types; ints.positive;
        default = 20;
        example = 40;
        description = ''
          Amount of free disk space, in gigabytes, below which a warning
          notification is shown.
        '';
      };
    };
  };
}
