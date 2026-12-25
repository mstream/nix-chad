{ config, lib, ... }:
let
  cfg = config.chad;
in
{
  config = {
    system = {
      keyboard = {
        enableKeyMapping = true;
        remapCapsLockToEscape = cfg.keyboard.remapCapsLock;
        userKeyMapping = lib.optional cfg.keyboard.remapLeftArrow {
          # Left Arrow
          HIDKeyboardModifierMappingSrc = 30064771152;
          # Right Control
          HIDKeyboardModifierMappingDst = 30064771300;
        };
      };
      primaryUser = cfg.user.name;
      stateVersion = 4;
    };
  };
  imports = [
    ./activation-scripts
    ./defaults
  ];
}
