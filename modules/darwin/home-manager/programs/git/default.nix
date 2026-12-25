{ chadLib, osConfig, ... }:
let
  cfg = osConfig.chad;
in
{
  programs.git = chadLib.modules.mkOverridable {
    enable = true;
    settings = {
      aliases = { };
      core = {
        autocrlf = "input";
        editor = "vim";
        hooksPath = ".githooks";
        ignorecase = false;
      };
      init = {
        defaultBranch = "master";
      };
      push = {
        autoSetupRemote = true;
        default = "simple";
      };
      user = {
        inherit (cfg.user) email name;
      };
    };
    ignores = [
      ".direnv"
      ".DS_Store"
      "*~"
      "*.swp"
    ];
    includes = builtins.map (
      {
        repositoryUrl,
        sshKeyPath,
        userEmail,
      }:
      {
        condition = "hasconfig:remote.*.url:${repositoryUrl}";
        contents = {
          core.sshCommand = "ssh -o IdentitiesOnly=yes -i ${sshKeyPath}";
          user.email = userEmail;
        };
      }
    ) cfg.git.alternativeGitIdentities;
  };
}
