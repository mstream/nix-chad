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
