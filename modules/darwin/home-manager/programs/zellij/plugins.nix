{
  keys,
  ...
}:
let
  locations = {
    sessionManager = "zellij:session-manager";
  };
in
{
  ${keys.welcomeScreen} = {
    _props = {
      location = locations.sessionManager;
    };
    welcome_screen = false;
  };
}
