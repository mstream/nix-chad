{
  keys,
  ...
}:
let
  locations = {
    bars = "zellij:bars";
    sessionManager = "zellij:session-manager";
  };

  mkBar = role: {
    _props = {
      location = locations.bars;
    };
    # Opens a new tab by default, regardless of the limit
    double_click_empty = "none";
    inherit role;
  };
in
{
  compact-bar = mkBar "compact-bar";
  tab-bar = mkBar "tab-bar";
  ${keys.welcomeScreen} = {
    _props = {
      location = locations.sessionManager;
    };
    welcome_screen = false;
  };
}
