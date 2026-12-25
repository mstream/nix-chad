{ inputs, ... }:
{
  imports = [
    inputs.treefmt-nix.flakeModule
  ];
  perSystem = _: {
    treefmt = {
      programs.nixfmt = {
        enable = true;
        width = 72;
      };
      projectRootFile = "flake.nix";
    };
  };
}
