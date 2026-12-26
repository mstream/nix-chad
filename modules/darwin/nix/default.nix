{
  config,
  lib,
  pkgs,
  ...
}:
let
  cfg = config.chad;
  inherit (pkgs.stdenv.hostPlatform) system;
  substitutersInfo = {
    "https://cache.nixos.org" =
      "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=";

    "https://nix-community.cachix.org" =
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs=";
  };

  substituterPublicKeys = lib.attrValues substitutersInfo;

  substituterUrls = lib.imap1 (
    idx: url: "${url}?priority=${toString idx}"
  ) (lib.attrNames substitutersInfo);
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
      # nix-darwin adds an entry for the nixpkgs used to build the system
      registry = {
        nixpkgs-unstable = {
          from = {
            id = "nixpkgs-unstable";
            type = "indirect";
          };
          to = {
            owner = "NixOS";
            ref = "master";
            repo = "nixpkgs";
            type = "github";
          };
        };
      };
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
