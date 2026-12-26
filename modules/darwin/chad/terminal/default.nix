{
  chadLib,
  config,
  lib,
  ...
}:
let
  cfg = config.chad;
in
{
  options = {
    chad.terminal = {
      abbreviations = {
        enable = lib.mkOption {
          type = lib.types.bool;
          default = true;
          description = ''
            Enables expandable command abbreviations.
          '';
        };
        extraAbbreviations = lib.mkOption {
          type = with lib.types; attrsOf str;
          default = { };
          example = {
            l = "less";
            gco = "git checkout";
          };
          description = ''
            An attribute set that maps aliases (the top level attribute names
            in this option) to abbreviations. Abbreviations are expanded with
            the longer phrase after they are entered.
            The "%" character marks a place for the cursor.
            When only Open Source software is allowed, plain aliases are used
            instead. The placeholder is skipped if it is the last word, and
            abbreviations which have it anywhere else are not available.
          '';
        };
      };
      bashInitExtra = lib.mkOption {
        type = lib.types.lines;
        default = "";
        example = ''
          export VAR1=val1
          export VAR2=val2
        '';
        description = ''
          Additional initialization for interactive Bash sessions.
        '';
      };
      directoryVariables = lib.mkOption {
        type = with lib.types; attrsOf (attrsOf str);
        default = { };
        example = {
          "Development/projects/work" = {
            DOCKER_DEFAULT_PLATFORM = "linux/amd64";
          };
        };
        description = ''
          Environment variables which are set only inside of the given
          directories, including all the directories below. Paths are
          relative to the home directory of the user.
          They are set with direnv, before the .envrc file of a project, so
          it can override them.
        '';
      };
      keyBindings = import ./key-bindings.nix { inherit lib; };
      keyMappings = import ./key-mappings.nix {
        inherit chadLib lib;
        inherit (cfg)
          moveDownKey
          moveLeftKey
          moveRightKey
          moveUpKey
          scrollDownKey
          scrollUpKey
          selectNextKey
          selectPreviousKey
          ;
      };
      warnAboutShadowedBinaries = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = ''
          Programs provided by Nix take precedence over the ones installed
          in other ways, for example with Homebrew. When enabled, a new
          shell session lists the programs which are ignored because of
          that, but only if the list has changed since the last time.
          The list can be displayed at any time with the
          "shadowed-binaries" command.
        '';
      };
      zshInitExtra = lib.mkOption {
        type = lib.types.lines;
        default = "";
        example = ''
          export VAR1=val1  
          export VAR2=val2
        '';
        description = ''
          Additional initialization for ZSH sessions.
        '';
      };
    };
  };
}
