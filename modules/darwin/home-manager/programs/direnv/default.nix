{
  chadLib,
  config,
  lib,
  osConfig,
  ...
}:
let
  inherit (config.home) homeDirectory;
  cfg = osConfig.chad;

  exportVariables = lib.mapAttrsToList (
    name: value: "export ${name}=${lib.escapeShellArg value}"
  );
in
{
  home.file = lib.mapAttrs' (
    directory: _:
    lib.nameValuePair "${directory}/.envrc" {
      text = ''
        # Managed by Nix Chad. Makes direnv work in the directories below
        # which do not have their own .envrc file.
      '';
    }
  ) cfg.terminal.directoryVariables;

  programs.direnv = lib.mkMerge [
    (chadLib.modules.mkOverridable {
      enable = true;
      enableZshIntegration = true;
      nix-direnv = {
        enable = true;
      };
    })
    {
      config = lib.mkIf (cfg.terminal.directoryVariables != { }) {
        whitelist.exact = map (
          directory: "${homeDirectory}/${directory}/.envrc"
        ) (lib.attrNames cfg.terminal.directoryVariables);
      };
      # Evaluated before every .envrc file, including the ones which belong
      # to repositories and should not be modified.
      stdlib = lib.concatStrings (
        lib.mapAttrsToList (directory: variables: ''
          case "$PWD/" in
            ${lib.escapeShellArg "${homeDirectory}/${directory}/"}*)
              ${lib.concatStringsSep "\n    " (exportVariables variables)}
              ;;
          esac
        '') cfg.terminal.directoryVariables
      );
    }
  ];
}
