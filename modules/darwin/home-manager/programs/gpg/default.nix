{
  chadLib,
  lib,
  osConfig,
  ...
}:
let
  cfg = osConfig.chad;

  # Without a key, the SSH agent provided by macOS is used
  useSshAgent = lib.mkIf (cfg.gpg.defaultKey != null) ''
    export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)
    gpgconf --launch gpg-agent
  '';
in
{
  programs = {
    bash.initExtra = useSshAgent;
    gpg = chadLib.modules.mkOverridable {
      enable = cfg.gpg.defaultKey != null;
      publicKeys = lib.optional (cfg.gpg.publicKey != null) {
        source = cfg.gpg.publicKey;
        trust = "ultimate";
      };
      settings = {
        no-auto-key-retrieve = true;
        no-comments = true;
        no-emit-version = true;
        default-key = cfg.gpg.defaultKey;
      };
    };
    zsh.initContent = useSshAgent;
  };
}
