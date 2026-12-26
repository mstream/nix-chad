{
  chadLib,
  lib,
  osConfig,
  ...
}:
let
  cfg = osConfig.chad;

  whenRemoteMatches = repositoryUrl: contents: {
    condition = "hasconfig:remote.*.url:${repositoryUrl}";
    inherit contents;
  };

  identityIncludes = map (
    {
      repositoryUrl,
      sshKeyPath,
      userEmail,
    }:
    whenRemoteMatches repositoryUrl {
      core.sshCommand = "ssh -o IdentitiesOnly=yes -i ${sshKeyPath}";
      user.email = userEmail;
    }
  ) cfg.git.alternativeGitIdentities;

  settingsIncludes = lib.concatMap (
    { repositoryUrls, settings }:
    map (
      repositoryUrl: whenRemoteMatches repositoryUrl settings
    ) repositoryUrls
  ) cfg.git.repositorySettings;
in
{
  programs.git = lib.mkMerge [
    (chadLib.modules.mkOverridable {
      enable = true;
      settings = {
        aliases = { };
        core = {
          autocrlf = "input";
          editor = "vim";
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
      includes = identityIncludes ++ settingsIncludes;
    })
    { settings = cfg.git.extraSettings; }
  ];
}
