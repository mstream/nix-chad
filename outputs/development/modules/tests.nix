{
  chadLib,
  chadLibBundle,
  lib,
  ...
}:
{
  flake.tests = {
    chadLib = chadLibBundle.tests;
    project = import ../../../test { inherit chadLib lib; };
  };
}
