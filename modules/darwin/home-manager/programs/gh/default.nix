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

  defaultDirectory = "${config.xdg.configHome}/gh";

  # Configurations used instead of the default one in some directories
  alternativeDirectories =
    lib.filter
      (
        directory:
        lib.hasPrefix "${homeDirectory}/" directory
        && directory != defaultDirectory
      )
      (
        lib.unique (
          lib.catAttrs "GH_CONFIG_DIR" (
            lib.attrValues cfg.terminal.directoryVariables
          )
        )
      );
in
{
  home.file = lib.listToAttrs (
    map (
      directory:
      lib.nameValuePair "${directory}/config.yml" {
        inherit (config.xdg.configFile."gh/config.yml") source;
      }
    ) alternativeDirectories
  );

  programs.gh = lib.mkMerge [
    (chadLib.modules.mkOverridable {
      enable = true;
      # Git keeps using the credentials stored in the macOS keychain
      gitCredentialHelper.enable = false;
      settings.aliases.co = "pr checkout";
    })
    { settings = { inherit (cfg.github) aliases; }; }
  ];
}
