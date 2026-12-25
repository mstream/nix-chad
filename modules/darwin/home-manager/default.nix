{
  chadLib,
  config,
  lib,
  ...
}:
{
  home-manager = {
    backupFileExtension = lib.mkDefault "backup";
    useGlobalPkgs = lib.mkDefault true;
    useUserPackages = lib.mkDefault true;
    users.${config.chad.user.name} = {
      imports = [ ./user-config.nix ];
      _module.args = { inherit chadLib; };
    };
  };
}
