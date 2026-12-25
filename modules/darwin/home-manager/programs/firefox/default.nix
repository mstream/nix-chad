{
  chadLib,
  osConfig,
  pkgs,
  ...
}:
let
  cfg = osConfig.chad;
  username = cfg.user.name;
  defaultProfile = import ./makeDefaultProfile.nix {
    inherit pkgs username;
    inherit (cfg) fontSize;
    inherit (cfg.browser) bookmarks extraExtensions;
  };
in
{
  programs.firefox = chadLib.modules.mkOverridable {
    # On macOS 27+, Firefox builds not signed by Mozilla cannot access the
    # default "Firefox" directory.
    configPath = "Library/Application Support/org.nixos.firefox";
    enable = true;
    package = pkgs.firefox;
    policies = {
      # FIXME
      # policies do not seem to work, at least not with non-standard
      # firefox-devedition package
      AllowFileSelectionDialogs = true;
      AppAutoUpdate = false;
    };
    profiles = {
      "${username}" = defaultProfile;
    };
  };
}
