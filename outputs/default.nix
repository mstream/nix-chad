{ inputs, ... }:
{
  debug = false;

  imports = [
    inputs.flake-parts.flakeModules.partitions
    ./chad-lib.nix
    ./public
  ];

  # Keeps the development inputs away from the users of this flake.
  partitionedAttrs = {
    checks = "development";
    devShells = "development";
    formatter = "development";
    packages = "development";
    tests = "development";
  };

  partitions.development = {
    extraInputsFlake = ./development;
    module = ./development/modules;
  };

  systems = [
    "aarch64-darwin"
    "x86_64-linux"
  ];
}
