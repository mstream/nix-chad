{ chadLib, config, ... }:
{
  home-manager = {
    backupFileExtension = "backup";
    useGlobalPkgs = true;
    useUserPackages = true;
    users.${config.chad.user.name} = {
      imports = [ ./user-config.nix ];
      _module.args = { inherit chadLib; };
    };
  };
}
