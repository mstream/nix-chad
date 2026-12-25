{ lib, ... }:
{
  options = {
    chad.software = {
      openSourceOnly = lib.mkOption {
        type = lib.types.bool;
        default = true;
        description = ''
          Restricts software to Open Source only.
        '';
      };
    };
  };
}
