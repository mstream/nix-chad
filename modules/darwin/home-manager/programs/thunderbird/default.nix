{
  chadLib,
  lib,
  osConfig,
  ...
}:
let
  cfg = osConfig.chad;
  signingEnabled = cfg.gpg.defaultKey != null;

  # Thunderbird accepts only the last 16 characters of a fingerprint
  toKeyId =
    fingerprint:
    lib.substring (lib.max 0 (
      lib.stringLength fingerprint - 16
    )) 16 fingerprint;

  accountDefaults = {
    thunderbird.enable = true;
  }
  // lib.optionalAttrs signingEnabled {
    gpg = {
      key = toKeyId cfg.gpg.defaultKey;
      signByDefault = true;
    };
  };
in
{
  accounts.email.accounts = lib.mkIf cfg.email.enable (
    lib.mapAttrs (
      _: account:
      lib.mkMerge [
        (chadLib.modules.mkOverridable accountDefaults)
        account
      ]
    ) cfg.email.accounts
  );

  programs.thunderbird = chadLib.modules.mkOverridable {
    inherit (cfg.email) enable;
    # It is updated together with other Nix packages
    policies.DisableAppUpdate = true;
    profiles.${cfg.user.name} = {
      isDefault = true;
      settings."mailnews.start_page.enabled" = false;
      # The built-in implementation of OpenPGP can't use keys of GPG
      withExternalGnupg = signingEnabled;
    };
  };
}
