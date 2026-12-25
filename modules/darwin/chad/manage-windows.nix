{ chadLib, ... }:
let
  windowExclusionModule = {
    options = with chadLib.options; {
      app = mkOption {
        type = with chadLib.types; str;
        example = "^Discord$";
        description = ''
          Regex for application name.
        '';
      };
      title = mkOption {
        type = with chadLib.types; str;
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
  options = with chadLib.options; {
    chad.manageWindows = {
      enable = mkOption {
        type = with chadLib.types; bool;
        default = false;
        description = ''
          Keep windows occupy maximum available share of space on desktop.
          Uses own emulation of multiple desktops/spaces.
        '';
      };
      exclusions = mkOption {
        type = with chadLib.types; listOf (submodule windowExclusionModule);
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
