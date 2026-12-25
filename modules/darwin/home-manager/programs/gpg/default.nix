{
  chadLib,
  lib,
  osConfig,
  ...
}:
let
  cfg = osConfig.chad;
in
{
  programs.gpg = chadLib.modules.mkOverridable {
    enable = cfg.gpg.defaultKey != null;
    settings = {
      no-auto-key-retrieve = true;
      no-comments = true;
      no-emit-version = true;
      default-key = cfg.gpg.defaultKey;
    };
  };

  # Without a key, the SSH agent provided by macOS is used
  programs.zsh.initContent = lib.mkIf (cfg.gpg.defaultKey != null) ''
    export SSH_AUTH_SOCK=$(gpgconf --list-dirs agent-ssh-socket)
    gpgconf --launch gpg-agent
  '';
}
