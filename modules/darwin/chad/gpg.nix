{ lib, ... }:
{
  options = {
    chad.gpg = {
      defaultKey = lib.mkOption {
        type = lib.types.nullOr lib.types.str;
        default = null;
        example = "0123456789ABCDEF0123456789ABCDEF01234567";
        description = ''
          A fingerprint of a key to be used for GPG signing by default.
          This is expected to be different for individuals.
          The key is not part of this repository and has to be provided
          manually. GPG is not configured when it is not set.
        '';
      };
      publicKey = lib.mkOption {
        type = lib.types.nullOr lib.types.path;
        default = null;
        example = lib.literalExpression "./public-key.asc";
        description = ''
          A file with your own public key. It is imported to the keyring
          and trusted ultimately, so do not use it for keys of other
          people. The file is copied to the Nix store, which everybody can
          read, so it must not contain any secret keys. Used only when the
          default key is set.
        '';
      };
      sshKeygrips = lib.mkOption {
        type = lib.types.listOf (lib.types.strMatching "[0-9A-Fa-f]{40}");
        default = [ ];
        example = [ "BE318F09150F6CB0724FFEC0319EE1D7FC029354" ];
        description = ''
          Keygrips of keys which the GPG agent offers for SSH
          authentication. A keygrip is not the same as a fingerprint. It
          is printed by "gpg --list-secret-keys --with-keygrip". Keys
          stored on smart cards do not have to be listed. Used only when
          the default key is set.
        '';
      };
    };
  };
}
