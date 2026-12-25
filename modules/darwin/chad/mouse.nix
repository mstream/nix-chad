{ lib, ... }:
{
  options = {
    chad.mouse = {
      naturalScrollDirection = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = ''
          Should content scroll opposite to the swipe/roll direction. 
        '';
      };
    };
  };
}
