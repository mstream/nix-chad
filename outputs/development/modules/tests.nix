{ chadLib, chadLibBundle, ... }:
{
  flake.tests = {
    chadLib = chadLibBundle.tests;
    project = import ../../../test { inherit chadLib; };
  };
}
