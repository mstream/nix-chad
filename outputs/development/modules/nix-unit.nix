{ inputs, ... }:
{
  imports = [
    inputs.nix-unit.modules.flake.default
  ];
  perSystem = _: {
    nix-unit = {
      inherit inputs;
      # Evaluating partitions fetches their inputs, which are not passed to
      # the sandbox. There is no upstream fix planned:
      # https://github.com/nix-community/nix-unit/issues/270
      allowNetwork = true;
      enableSystemAgnostic = true;
    };
  };
}
