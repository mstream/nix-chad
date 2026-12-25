{ inputs, ... }:
let
  chadLibBundle = import ../lib { inherit (inputs) nixpkgs yants; };
in
{
  _module.args = {
    inherit chadLibBundle;
    chadLib = chadLibBundle.implementation;
  };
}
