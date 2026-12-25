{ chadLib, lib, ... }:
let
  keyCombinationSpecModule = {
    options = {
      modifierKeys = lib.mkOption {
        description = ''
          A list of modifier keys.
        '';
        example = with chadLib.constants.keys.modifiers.members; [
          command
          shift
        ];
        readOnly = true;
        type =
          with lib.types;
          listOf (enum (lib.attrValues chadLib.constants.keys.modifiers.members));
        visible = true;
      };
      otherKey = lib.mkOption {
        description = ''
          A non-modifier key.
        '';
        example = chadLib.constants.keys.others.members."S";
        readOnly = true;
        type =
          with lib.types;
          enum (lib.attrValues chadLib.constants.keys.others.members);
        visible = true;
      };
    };
  };

  enabledShortcuts = {
    ${chadLib.shortcuts.api.actions.members.screenshot} = {
      modifierKeys = with chadLib.constants.keys.modifiers.members; [
        command
        shift
      ];
      otherKey = chadLib.constants.keys.others.members."S";
    };
  };
in
{
  options.chad.keyboard = {
    disableKeyRepeat = lib.mkOption {
      default = true;
      description = ''
        Holding keys does not make characters being typed repeatedly.
      '';
      type = lib.types.bool;
    };
    remapCapsLock = lib.mkOption {
      default = true;
      description = ''
        Treat Caps Lock key as Escape key.
      '';
      type = lib.types.bool;
    };
    remapLeftArrow = lib.mkOption {
      default = false;
      description = ''
        Treat Left Arrow key as Right Control key.
      '';
      type = lib.types.bool;
    };
    shortcuts = lib.mkOption {
      default = enabledShortcuts;
      description = ''
        A set of macOS desktop-level shortcuts.
      '';
      readOnly = true;
      type = with lib.types; attrsOf (submodule keyCombinationSpecModule);
      visible = true;
    };
  };
}
