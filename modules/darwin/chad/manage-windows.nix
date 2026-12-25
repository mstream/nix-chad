{ lib, ... }:
let
  windowExclusionModule = {
    options = {
      app = lib.mkOption {
        type = lib.types.str;
        example = "^Discord$";
        description = ''
          Regex for application name.
        '';
      };
      title = lib.mkOption {
        type = lib.types.str;
        default = ".*";
        example = ".*Dialog$";
        description = ''
          Regex for window title.
        '';
      };
    };
  };
in
{
  options = {
    chad.manageWindows = {
      enable = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = ''
          Keep windows occupy maximum available share of space on desktop.
          Uses own emulation of multiple desktops/spaces.
        '';
      };
      exclusions = lib.mkOption {
        type = with lib.types; listOf (submodule windowExclusionModule);
        default = [ ];
        example = [
          {
            app = "^Discord$";
            title = ".*Dialog$";
          }
        ];
        description = ''
          List of windows which should be floating instead of being
          managed automatically.
          Application names and window titles can be figured out using
          this command:
          ```shell
            aerospace list-windows --all
          ```
        '';
      };
    };
  };
}
