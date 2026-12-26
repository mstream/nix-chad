{
  chadLib,
  flake-parts-lib,
  inputs,
  self,
  ...
}:
let
  system = "aarch64-darwin";

  makeChadOutputs = config: {
    apps.${system}.switch = {
      type = "app";
      program = chadLib.meta.getExe (
        import ./packages/switch {
          pkgs = import inputs.nixpkgs { inherit system; };
          sshKeygrips = config.gpg.sshKeygrips or [ ];
          userName = config.user.name;
        }
      );
    };

    darwinConfigurations.macbook = inputs.nix-darwin.lib.darwinSystem {
      modules = [
        self.darwinModules.default
        {
          chad = config;
          nixpkgs.hostPlatform = system;
        }
      ];
    };
  };
in
{
  imports = [ inputs.nix-darwin.flakeModules.default ];

  flake = {
    darwinModules.default =
      flake-parts-lib.importApply ../../modules/darwin
        { inherit chadLib inputs; };

    lib.chad = makeChadOutputs;

    templates.default = {
      description = "A default template";
      path = ./templates/default;
    };
  };
}
