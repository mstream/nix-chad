{ lib, ... }:
let
  keyBindingOptions = {
    chars = lib.mkOption {
      type = lib.types.str;
      description = ''
        Substitution.
      '';
    };
    key = lib.mkOption {
      type = lib.types.str;
      description = ''
        Key.
      '';
    };
    mods = lib.mkOption {
      type = lib.types.str;
      description = ''
        Modifier key(s).
      '';
    };
  };
in
lib.mkOption {
  type =
    with lib.types;
    listOf (submodule {
      options = keyBindingOptions;
    });
  default = [ ];
  example = [
    {
      chars = "\\u000c";
      key = "K";
      mods = "Control";
    }
  ];
  description = ''
    Additional key bindings for terminal emulator. 
  '';
}
