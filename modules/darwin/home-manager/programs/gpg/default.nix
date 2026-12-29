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
    # Starts the agent unless it is already running. "gpgconf --launch" does
    # the same, but takes half a second even when there is nothing to start.
    gpg-connect-agent --quiet /bye >/dev/null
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
