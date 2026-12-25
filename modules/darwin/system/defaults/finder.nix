{ lib, ... }: {
  config.system.defaults.finder = lib.mapAttrs (_: lib.mkDefault) {
    _FXEnableColumnAutoSizing = true;
    _FXShowPosixPathInTitle = false;
    _FXSortFoldersFirst = true;
    _FXSortFoldersFirstOnDesktop = true;
    AppleShowAllExtensions = true;
    AppleShowAllFiles = true;
    CreateDesktop = false;
    FXDefaultSearchScope = "SCcf";
    FXEnableExtensionChangeWarning = false;
    FXPreferredViewStyle = "Nlsv";
    FXRemoveOldTrashItems = false;
    NewWindowTarget = "Computer";
    NewWindowTargetPath = null;
    QuitMenuItem = true;
    ShowExternalHardDrivesOnDesktop = false;
    ShowHardDrivesOnDesktop = false;
    ShowMountedServersOnDesktop = false;
    ShowPathbar = true;
    ShowRemovableMediaOnDesktop = false;
    ShowStatusBar = true;
  };
}
