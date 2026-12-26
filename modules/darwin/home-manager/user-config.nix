{
  lib,
  osConfig,
  pkgs,
  ...
}:
let
  cfg = osConfig.chad;
  proprietaryPackages = [ ];
  otherPackages =
    with pkgs;
    [
      bat
      coreutils
      docker
      editorconfig-checker
      gawk
      nmap
      nodejs
      (python3.withPackages (ppkgs: with ppkgs; [ pip ]))
      tldr
      tree
      unixtools.watch
    ]
    ++ lib.optionals (!cfg.software.openSourceOnly) proprietaryPackages;
  userDefinedDirectories = lib.listToAttrs (
    lib.imap0 (
      idx: dir:
      lib.nameValuePair "homeDirectory${toString idx}" {
        recursive = true;
        target = "${dir}/.keep";
        text = "";
      }
    ) cfg.user.homeDirectories
  );

  gnupgDirectories = lib.optionalAttrs (cfg.gpg.defaultKey != null) {
    gnupgGpgAgent = {
      recursive = true;
      target = ".gnupg/gpg-agent.conf";
      text = ''
        enable-ssh-support
        default-cache-ttl 60
        max-cache-ttl 120
      '';
    };
    # Without any keys, it is left to be managed by the agent
    gnupgSshControl = lib.mkIf (cfg.gpg.sshKeygrips != [ ]) {
      recursive = true;
      target = ".gnupg/sshcontrol";
      text = lib.concatLines cfg.gpg.sshKeygrips;
    };
  };

  npmGlobalDirectoryPath = ".cache/npm/global";

  npmFiles = {
    ".npmrc" = {
      text = ''
        prefix=/Users/${cfg.user.name}/${npmGlobalDirectoryPath}
        registry=https://registry.npmjs.org/
      '';
    };
  };

  homeFiles =
    lib.recursiveUpdate gnupgDirectories userDefinedDirectories // npmFiles;
in
{
  imports = [
    ./programs/alacritty
    ./programs/awscli
    ./programs/bash
    ./programs/bat
    ./programs/delta
    ./programs/direnv
    ./programs/firefox
    ./programs/gh
    ./programs/git
    ./programs/gpg
    ./programs/java
    ./programs/jq
    ./programs/pandoc
    ./programs/password-store
    ./programs/path
    ./programs/ssh
    ./programs/vscode
    ./programs/yt-dlp
    ./programs/zellij
    ./programs/zsh
  ];

  config = {
    home = {
      enableNixpkgsReleaseCheck = lib.mkDefault true;
      file = homeFiles;
      packages = otherPackages ++ cfg.extraPackages pkgs;
      sessionPath = [
        "$HOME/${npmGlobalDirectoryPath}/bin"
        "$HOME/.local/bin"
      ];
      sessionVariables = {
        DIRENV_WARN_TIMEOUT = lib.mkDefault "30s";
      };
      # Deliberately not tied to the nixpkgs release version. It should
      # change only after migrating the state of the affected programs, as
      # described in the Home Manager release notes.
      stateVersion = lib.mkDefault "26.05";
    };
  };
}
