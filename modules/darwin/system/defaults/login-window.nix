{ lib, ... }: {
  config.system.defaults.loginwindow = lib.mapAttrs (_: lib.mkDefault) {
    SHOWFULLNAME = true;
    autoLoginUser = "Off";
    DisableConsoleAccess = true;
    GuestEnabled = false;
    LoginwindowText = null;
    PowerOffDisabledWhileLoggedIn = true;
    RestartDisabled = false;
    RestartDisabledWhileLoggedIn = true;
    ShutDownDisabled = false;
    ShutDownDisabledWhileLoggedIn = true;
    SleepDisabled = false;
  };
}
