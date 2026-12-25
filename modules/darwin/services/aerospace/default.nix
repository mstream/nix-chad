{ chadLib, config, ... }:
let
  cfg = config.chad;
  inherit (cfg.manageWindows) enable;
  actions = chadLib.enum.create {
    mappings = {
      value = {
        moveNodeToWorkspace = "move-node-to-workspace";
        switchToWorkspace = "workspace";
      };
    };
    memberNames = [
      "moveNodeToWorkspace"
      "switchToWorkspace"
    ];
    name = "aerospaceActions";
  };

  genGapSizeAttrs =
    keys: chadLib.attrsets.genAttrs keys (chadLib.functions.constant 16);
in
{
  services.aerospace = {
    inherit enable;
    settings = {
      accordion-padding = 90;
      after-startup-command = [ "layout tiles" ];
      automatically-unhide-macos-hidden-apps = true;
      config-version = 2;
      default-root-container-layout = "tiles";
      default-root-container-orientation = "auto";
      enable-normalization-flatten-containers = true;
      enable-normalization-opposite-orientation-for-nested-containers = true;
      gaps = {
        inner = genGapSizeAttrs [
          "horizontal"
          "vertical"
        ];
        outer = genGapSizeAttrs [
          "bottom"
          "left"
          "right"
          "top"
        ];
      };
      key-mapping.preset = "qwerty";
      mode.main.binding = import ./binding {
        inherit
          actions
          chadLib
          ;
      };
      on-window-detected = chadLib.core.map (
        { app, title }:
        {
          "if" = {
            app-name-regex-substring = app;
            window-title-regex-substring = title;
          };
          run = "layout floating";
        }
      ) cfg.manageWindows.exclusions;
      # Keep in sync with the workspaces used in ./binding
      persistent-workspaces = chadLib.core.map chadLib.core.toString (
        chadLib.lists.range 1 9
      );
    };
  };
}
