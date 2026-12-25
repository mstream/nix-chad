/**
  Entry point of the nix-darwin module. The first set of arguments comes
  from this flake, so that nothing has to be passed with specialArgs by
  the user of the module.
*/
{ chadLib, inputs }:
{ lib, ... }:
{
  imports = [
    inputs.home-manager.darwinModules.home-manager
    inputs.nix-rosetta-builder.darwinModules.default
    # FIXME nixvim does not work as a Home Manager module because of an
    # infinite recursion issue. It feels like it should belong there, so
    # different users could have different vim configurations.
    inputs.nixvim.nixDarwinModules.nixvim
    ./chad
    ./documentation.nix
    ./environment.nix
    ./fonts.nix
    ./home-manager
    ./nix
    (lib.modules.importApply ./nixpkgs.nix { inherit inputs; })
    ./power.nix
    ./programs
    ./nix-rosetta-builder.nix
    ./security.nix
    ./services
    ./system
    ./users.nix
  ];

  _module.args = { inherit chadLib; };
}
