{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.chad;
  inherit (pkgs.stdenv.hostPlatform) system;
  # Used in addition to cache.nixos.org, which nix-darwin adds by default.
  # Listing it here as well would make Nix query it twice.
  substitutersInfo = {
    "https://nix-community.cachix.org" =
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=";
  };

  substituterPublicKeys = lib.attrValues substitutersInfo;
  substituterUrls = lib.attrNames substitutersInfo;
in
{
  config = {
    nix = {
      # Flakes are used instead. <nixpkgs> still points to the nixpkgs used
      # to build the system.
      channel.enable = lib.mkDefault false;
      checkConfig = true;
      linux-builder.enable = cfg.initialSetup;
      package = pkgs.nix;
      settings = {
        inherit system;
        auto-optimise-store = false;
        download-buffer-size = 134217728;
        experimental-features = [
          "nix-command"
          "flakes"
        ];
        extra-platforms = [ system ];
        fallback = true;
        sandbox = true;
        ssl-cert-file = cfg.sslCertFilePath;
        substituters = substituterUrls;
        trusted-public-keys = substituterPublicKeys;
        trusted-substituters = substituterUrls;
        trusted-users = [ cfg.user.name ];
      };
    };
  };

  imports = [
    ./gc.nix
    ./optimise.nix
  ];
}
