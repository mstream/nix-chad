{ chadLib, inputs, ... }:
let
  nixosVersion = inputs.nixpkgs.lib.trivial.release;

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
        (import ./darwin.nix).makeSystem inputs chadLib system nixosVersion
          config;
    };

  supportedDarwinSystems = [ "aarch64-darwin" ];
in
{
  flake = {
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
