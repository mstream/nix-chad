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
    chad.editor = {
      extremeMeasures = lib.mkOption {
        type = lib.types.bool;
        default = false;
        description = ''
          Make editor block repetitive actions that could be replaced
          with more robust alternative.
        '';
      };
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
      documentWidth = lib.mkOption {
        type = lib.types.int;
        default = 72;
        description = ''
          Ideal maximum document's width measured in number of characters.
        '';
      };
      lineNumbering = lib.mkOption {
        type =
          with lib.types;
          enum [
            "absolute"
            "relative"
          ];
        default = "relative";
        description = ''
          Absolute: line numbers counted from the beginning of the document
          Relative: line numbers counted from the current cursor position
        '';
      };
      tabWidth = lib.mkOption {
        type = lib.types.int;
        default = 2;
        description = ''
          Tabulation width measured in number of characters.
        '';
      };
    };
  };
}
