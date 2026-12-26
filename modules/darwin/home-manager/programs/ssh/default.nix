{
  chadLib,
  config,
  lib,
  osConfig,
  ...
}:
let
  cfg = osConfig.chad;
in
{
  programs.ssh = lib.mkMerge [
    (chadLib.modules.mkOverridable {
      enable = true;
      # Deprecated. The defaults of OpenSSH are used instead.
      enableDefaultConfig = false;
    })
    {
      # Colima adds this line on its own when it is missing, which is not
      # possible with a read-only file. It is ignored if there is no such
      # file.
      includes = [ "${config.home.homeDirectory}/.colima/ssh_config" ];
      settings = cfg.ssh.hosts;
    }
  ];
}
