{ chadLib, ... }: {
  programs.gh = chadLib.modules.mkOverridable {
    enable = true;
    # Git keeps using the credentials stored in the macOS keychain
    gitCredentialHelper.enable = false;
    settings.aliases.co = "pr checkout";
  };
}
