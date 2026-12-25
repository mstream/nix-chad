{
  chadLib,
  flake-parts-lib,
  inputs,
  self,
  ...
}:
let
  makeChadOutputs =
    { config, system }:
    {
      apps.${system}.switch = {
        type = "app";
        program = chadLib.meta.getExe (
          import ./packages/switch {
            inherit system;
            pkgs = import inputs.nixpkgs { inherit system; };
            userName = config.user.name;
          }
        );
      };

      darwinConfigurations.macbook.${system} =
        inputs.nix-darwin.lib.darwinSystem
          {
            modules = [
              self.darwinModules.default
              {
                chad = config;
                nixpkgs.hostPlatform = system;
              }
            ];
          };
    };

  supportedDarwinSystems = [ "aarch64-darwin" ];
in
{
  imports = [ inputs.nix-darwin.flakeModules.default ];

  flake = {
    darwinModules.default =
      flake-parts-lib.importApply ../../modules/darwin
        { inherit chadLib inputs; };

    lib.chad =
      config:
      chadLib.attrsets.generate supportedDarwinSystems (
        system: makeChadOutputs { inherit config system; }
      );

    templates.default = {
      description = "A default template";
      path = ./templates/default;
    };
  };
}
