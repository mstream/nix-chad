{ lib, ... }: {
  config.system.defaults.WindowManager = lib.mapAttrs (_: lib.mkDefault) {
    AutoHide = false;
    AppWindowGroupingBehavior = true;
    EnableStandardClickToShowDesktop = false;
    GloballyEnabled = false;
    EnableTiledWindowMargins = false;
    EnableTilingByEdgeDrag = false;
    EnableTilingOptionAccelerator = false;
    EnableTopTilingByEdgeDrag = false;
    HideDesktop = true;
    StageManagerHideWidgets = true;
    StandardHideDesktopIcons = true;
    StandardHideWidgets = true;
  };
}
