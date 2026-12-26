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

  directoryIncludes = lib.concatMap (
    { directories, settings, ... }:
    map (directory: {
      # The trailing slash makes it match everything below
      condition = "gitdir:~/${directory}/";
      contents = settings;
    }) directories
  ) cfg.git.repositorySettings;

  remoteIncludes = lib.concatMap (
    { repositoryUrls, settings, ... }:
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
      # The last one takes precedence
      includes = directoryIncludes ++ identityIncludes ++ remoteIncludes;
    })
    { settings = cfg.git.extraSettings; }
  ];
}
